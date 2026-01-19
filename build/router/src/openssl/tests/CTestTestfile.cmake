# CMake generated Testfile for 
# Source directory: /home/dingr/program/mysql-server-auto-explain-trunk/router/src/openssl/tests
# Build directory: /home/dingr/program/mysql-server-auto-explain-trunk/build/router/src/openssl/tests
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(routertest_openssl_tls "/home/dingr/program/mysql-server-auto-explain-trunk/build/runtime_output_directory/routertest_openssl_tls")
set_tests_properties(routertest_openssl_tls PROPERTIES  ENVIRONMENT "CMAKE_SOURCE_DIR=/home/dingr/program/mysql-server-auto-explain-trunk/router;CMAKE_BINARY_DIR=/home/dingr/program/mysql-server-auto-explain-trunk/build/router;LD_LIBRARY_PATH=;DYLD_LIBRARY_PATH=;TSAN_OPTIONS=suppressions=/home/dingr/program/mysql-server-auto-explain-trunk/router/tsan.supp;" _BACKTRACE_TRIPLES "/home/dingr/program/mysql-server-auto-explain-trunk/cmake/mysql_add_executable.cmake;245;ADD_TEST;/home/dingr/program/mysql-server-auto-explain-trunk/router/cmake/testing.cmake;120;MYSQL_ADD_EXECUTABLE;/home/dingr/program/mysql-server-auto-explain-trunk/router/cmake/testing.cmake;82;_ADD_TEST_FILE;/home/dingr/program/mysql-server-auto-explain-trunk/router/src/openssl/tests/CMakeLists.txt;27;ADD_GOOGLETEST_FILE;/home/dingr/program/mysql-server-auto-explain-trunk/router/src/openssl/tests/CMakeLists.txt;0;")
