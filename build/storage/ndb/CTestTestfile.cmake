# CMake generated Testfile for 
# Source directory: /home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb
# Build directory: /home/dingr/program/mysql-server-auto-explain-trunk/build/storage/ndb
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(ndb_bitmap-t "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/ndb_bitmap-t")
set_tests_properties(ndb_bitmap-t PROPERTIES  LABELS "NDB" _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/cmake/ndb_add_test.cmake;49;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/CMakeLists.txt;152;NDB_ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/CMakeLists.txt;0;")
add_test(ndb_blobs_buffer-t "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/ndb_blobs_buffer-t")
set_tests_properties(ndb_blobs_buffer-t PROPERTIES  LABELS "NDB" _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/cmake/ndb_add_test.cmake;49;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/CMakeLists.txt;153;NDB_ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/CMakeLists.txt;0;")
add_test(ndb_binlog_index_rows-t "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/ndb_binlog_index_rows-t")
set_tests_properties(ndb_binlog_index_rows-t PROPERTIES  LABELS "NDB" _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/cmake/ndb_add_test.cmake;49;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/CMakeLists.txt;154;NDB_ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/storage/ndb/CMakeLists.txt;0;")
subdirs("include")
subdirs("src")
