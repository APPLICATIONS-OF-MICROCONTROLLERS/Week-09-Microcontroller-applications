# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/opt/esp/idf/components/bootloader/subproject"
  "/project/lab09/HelloWorld/build/bootloader"
  "/project/lab09/HelloWorld/build/bootloader-prefix"
  "/project/lab09/HelloWorld/build/bootloader-prefix/tmp"
  "/project/lab09/HelloWorld/build/bootloader-prefix/src/bootloader-stamp"
  "/project/lab09/HelloWorld/build/bootloader-prefix/src"
  "/project/lab09/HelloWorld/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/project/lab09/HelloWorld/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/project/lab09/HelloWorld/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
