# CMake generated Testfile for 
# Source directory: /home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/innodb
# Build directory: /home/dingr/program/mysql-server-auto-explain-trunk/build/unittest/gunit/innodb
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(merge_innodb_tests-t "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/merge_innodb_tests-t")
set_tests_properties(merge_innodb_tests-t PROPERTIES  _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/innodb/CMakeLists.txt;82;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/innodb/CMakeLists.txt;0;")
subdirs("lob")
