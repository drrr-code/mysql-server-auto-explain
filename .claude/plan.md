# 实现计划：添加DISK_SEEK_BASE_COST的调整功能

## 目标
将DISK_SEEK_BASE_COST、BLOCKS_IN_AVG_SEEK和DISK_SEEK_PROP_COST从编译时常量改为可配置的参数，存储在mysql.engine_cost表中。

## 当前实现分析

### 1. 当前常量定义（sql/opt_costmodel.h:43-45）
```cpp
constexpr const double DISK_SEEK_BASE_COST{0.9};
constexpr const int BLOCKS_IN_AVG_SEEK{128};
constexpr const double DISK_SEEK_PROP_COST{0.1 / BLOCKS_IN_AVG_SEEK};
```

### 2. 使用位置
- `sql/opt_costmodel.h:357-361`: disk_seek_base_cost()方法
- `sql/opt_costmodel.h:388-395`: disk_seek_cost()方法
- `sql/uniques.cc:602-605`: 计算磁盘写入成本
- `sql/handler.cc:7474`: 计算扫描成本

### 3. 现有cost常量模式
- SE_cost_constants类存储：io_block_read_cost和memory_block_read_cost
- engine_cost表定义在scripts/mysql_system_tables.sql:558-572
- SE_cost_constants::set()方法在sql/opt_costconstants.cc:95-125

## 实现方案

### 方案选择
将DISK_SEEK_BASE_COST和BLOCKS_IN_AVG_SEEK作为两个独立的cost常量添加到engine_cost表中。DISK_SEEK_PROP_COST将作为派生值计算（0.1 / BLOCKS_IN_AVG_SEEK）。

**理由**：
- DISK_SEEK_BASE_COST代表磁盘寻道的基础成本（半圈旋转时间）
- BLOCKS_IN_AVG_SEEK代表平均寻道距离（块数）
- DISK_SEEK_PROP_COST是派生值，不需要单独存储

### 实现步骤

#### 步骤1：修改SE_cost_constants类（sql/opt_costconstants.h）
1. 添加成员变量：
   - `double m_disk_seek_base_cost`
   - `double m_blocks_in_avg_seek`
   - `bool m_disk_seek_base_cost_default`
   - `bool m_blocks_in_avg_seek_default`

2. 在构造函数中初始化默认值：
   - `m_disk_seek_base_cost = 0.9`
   - `m_blocks_in_avg_seek = 128.0`

3. 添加访问方法：
   - `double disk_seek_base_cost() const`
   - `double blocks_in_avg_seek() const`

#### 步骤2：修改SE_cost_constants::set()方法（sql/opt_costconstants.cc）
在set()方法中添加两个新的cost常量识别：
```cpp
// DISK_SEEK_BASE_COST
if (my_strcasecmp(&my_charset_utf8mb3_general_ci, "DISK_SEEK_BASE_COST",
                  name.str) == 0) {
  update_cost_value(&m_disk_seek_base_cost,
                    &m_disk_seek_base_cost_default, value, default_value);
  return COST_CONSTANT_OK;
}
// BLOCKS_IN_AVG_SEEK
if (my_strcasecmp(&my_charset_utf8mb3_general_ci, "BLOCKS_IN_AVG_SEEK",
                  name.str) == 0) {
  update_cost_value(&m_blocks_in_avg_seek,
                    &m_blocks_in_avg_seek_default, value, default_value);
  return COST_CONSTANT_OK;
}
```

#### 步骤3：修改Cost_model_table类（sql/opt_costmodel.h）
1. 删除编译时常量定义（第43-45行）

2. 修改disk_seek_base_cost()方法：
```cpp
double disk_seek_base_cost() const {
  assert(m_initialized);
  return m_se_cost_constants->disk_seek_base_cost() * io_block_read_cost(1.0);
}
```

3. 添加disk_seek_prop_cost()方法：
```cpp
double disk_seek_prop_cost() const {
  assert(m_initialized);
  const double blocks = m_se_cost_constants->blocks_in_avg_seek();
  return (0.1 / blocks) * io_block_read_cost(1.0);
}
```

4. 修改disk_seek_cost()方法以使用新的disk_seek_prop_cost()方法

#### 步骤4：修改engine_cost表定义（scripts/mysql_system_tables.sql）
在default_value的CASE语句中添加新的cost常量：
```sql
default_value FLOAT GENERATED ALWAYS AS
  (CASE cost_name
     WHEN 'io_block_read_cost' THEN 1.0
     WHEN 'memory_block_read_cost' THEN 0.25
     WHEN 'disk_seek_base_cost' THEN 0.9
     WHEN 'blocks_in_avg_seek' THEN 128.0
     ELSE NULL
   END) VIRTUAL,
```

#### 步骤5：修改表升级脚本（scripts/mysql_system_tables_fix.sql）
在engine_cost表的default_value列定义中添加新的CASE分支（与步骤4相同）。

#### 步骤6：添加测试用例
在mysql-test/t/opt_costmodel.test中添加测试：
1. 测试修改disk_seek_base_cost的值
2. 测试修改blocks_in_avg_seek的值
3. 验证FLUSH OPTIMIZER_COSTS后生效
4. 验证查询计划成本的变化

#### 步骤7：更新单元测试
修改unittest/gunit/opt_costmodel-t.cc，添加对新cost常量的测试。

## 预期效果

1. 用户可以通过UPDATE语句调整disk_seek_base_cost和blocks_in_avg_seek：
```sql
UPDATE mysql.engine_cost
SET cost_value = 1.5
WHERE cost_name = 'disk_seek_base_cost';

FLUSH OPTIMIZER_COSTS;
```

2. 这些参数将影响：
   - 磁盘扫描成本估算（handler.cc中的get_sweep_read_cost）
   - Unique操作的成本估算（uniques.cc）
   - 范围优化器的成本估算（range_optimizer.cc）

3. 向后兼容：如果用户不修改这些值，将使用默认值（0.9和128），与当前行为一致。

## 风险和注意事项

1. **向后兼容性**：默认值与当前编译时常量相同，确保向后兼容
2. **参数验证**：SE_cost_constants::set()方法会验证值必须为正数
3. **性能影响**：从成员变量读取而不是编译时常量，性能影响可忽略不计
4. **测试覆盖**：需要添加充分的测试用例验证功能正确性

## 文件修改清单

1. `sql/opt_costconstants.h` - 添加成员变量和访问方法
2. `sql/opt_costconstants.cc` - 修改set()方法
3. `sql/opt_costmodel.h` - 修改disk_seek相关方法
4. `scripts/mysql_system_tables.sql` - 修改表定义
5. `scripts/mysql_system_tables_fix.sql` - 修改升级脚本
6. `mysql-test/t/opt_costmodel.test` - 添加测试用例
7. `mysql-test/r/opt_costmodel.result` - 更新测试结果
8. `unittest/gunit/opt_costmodel-t.cc` - 更新单元测试
