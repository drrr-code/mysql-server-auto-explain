# Install script for directory: /home/dingr/program/mysql-server-auto-explain-trunk/include

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/usr/local/mysql")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "RelWithDebInfo")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Development" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE FILE FILES
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/errmsg.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/my_command.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/my_compress.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/my_list.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/mysql.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/mysql_com.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/mysql_time.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/build/include/mysql_version.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/build/include/mysqld_error.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/field_types.h"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Development" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/mysql" TYPE FILE FILES
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/mysql/client_plugin.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/mysql/plugin_auth_common.h"
    "/home/dingr/program/mysql-server-auto-explain-trunk/include/mysql/udf_registration_types.h"
    )
endif()

