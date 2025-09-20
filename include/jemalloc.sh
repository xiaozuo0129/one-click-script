#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

install_jemalloc() {
  if [ ! -e "/usr/local/lib/libjemalloc.so" ]; then
    yum_download "gcc gcc-c++"
    src_download "$jemalloc_url"
    pushd ./src >/dev/null
    tar jxf jemalloc-$jemalloc_ver.tar.bz2
    checking "jemalloc package"

    pushd jemalloc-${jemalloc_ver} >/dev/null
    ./configure -prefix=/usr/local/jemalloc --libdir=/usr/local/lib
    make && make install
    echo /usr/local/lib >>/etc/ld.so.conf
    ldconfig

    checking "Installation info "
    colo_green "Jemalloc Installation succeeded"
    popd >/dev/null
    popd >/dev/null
  else
    colo_yellow "warning:/usr/local/jemalloc Already exists"
  fi

}
