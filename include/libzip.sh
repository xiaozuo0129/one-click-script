#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

install_libzip() {
  if [ ! -e "/usr/local/lib/libzip.la" ]; then
    yum_download "gcc gcc-c++  zlib-devel perl"
    src_download "$libzip_url"
    pushd ./src >/dev/null
    tar zxf libzip-$libzip_ver.tar.gz
    checking "libzip package"
    pushd libzip-${libzip_ver} >/dev/null
    ./configure
    make && make install
    checking "libzip Installation info "
    colo_green "libzip Installation succeeded"
    export PKG_CONFIG_PATH="/usr/local/lib/pkgconfig/"

    popd >/dev/null
    rm -rf libzip-${libzip_ver}
    popd >/dev/null
  fi
}
