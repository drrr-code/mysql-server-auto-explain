# CMake generated Testfile for 
# Source directory: /home/dingr/program/mysql-server-auto-explain-trunk/router/src/mysql_rest_service/tests
# Build directory: /home/dingr/program/mysql-server-auto-explain-trunk/build/router/src/mysql_rest_service/tests
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(routertest_mrs_plugin "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/routertest_mrs_plugin")
set_tests_properties(routertest_mrs_plugin PROPERTIES  ENVIRONMENT "CMAKE_SOURCE_DIR=/home/dingr/program/mysql-server-auto-explain-trunk/router;CMAKE_BINARY_DIR=/home/dingr/program/mysql-server-auto-explain-trunk/build/router;LD_LIBRARY_PATH=;DYLD_LIBRARY_PATH=;TSAN_OPTIONS=suppressions=/home/dingr/program/mysql-server-auto-explain-trunk/router/tsan.supp;" _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/router/cmake/testing.cmake;120;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/router/cmake/testing.cmake;53;_ADD_TEST_FILE;/home/dingr/program/mysql-server-auto-explain-trunk/router/cmake/testing.cmake;39;ADD_ROUTER_TEST_FILE;/home/dingr/program/mysql-server-auto-explain-trunk/router/src/mysql_rest_service/tests/CMakeLists.txt;33;ADD_TEST_FILE;/home/dingr/program/mysql-server-auto-explain-trunk/router/src/mysql_rest_service/tests/CMakeLists.txt;0;")
