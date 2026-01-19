# CMake generated Testfile for 
# Source directory: /home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit
# Build directory: /home/dingr/program/mysql-server-auto-explain-trunk/build/unittest/gunit
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(merge_small_tests "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/merge_small_tests-t")
set_tests_properties(merge_small_tests PROPERTIES  _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;355;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;0;")
add_test(merge_large_tests "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/merge_large_tests-t")
set_tests_properties(merge_large_tests PROPERTIES  _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;368;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;0;")
add_test(rpl_channel_credentials "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/rpl_channel_credentials-t")
set_tests_properties(rpl_channel_credentials PROPERTIES  _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;429;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;0;")
add_test(rpl_commit_order_queue "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/rpl_commit_order_queue-t")
set_tests_properties(rpl_commit_order_queue PROPERTIES  _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;439;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/unittest/gunit/CMakeLists.txt;0;")
subdirs("ddl_rewriter")
subdirs("innodb")
subdirs("components/mysql_server")
subdirs("components/keyring_common")
subdirs("xplugin")
subdirs("group_replication")
subdirs("libmysqlgcs")
subdirs("temptable")
subdirs("binlogevents")
subdirs("memory")
subdirs("containers")
subdirs("locks")
subdirs("changestreams")
subdirs("libs/utils")
subdirs("libs/serialization")
