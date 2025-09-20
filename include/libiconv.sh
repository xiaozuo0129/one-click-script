#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

install_libiconv() {
  if [ ! -e "/usr/local/lib/liblibiconv.so" ]; then
    yum_download "gcc gcc-c++"
    src_download "$libiconv_url"
    pushd ./src >/dev/null
    tar jxf libiconv-$libiconv_ver.tar.bz2
    checking "libiconv package"

    pushd libiconv-${libiconv_ver} >/dev/null
    ./configure -prefix=/usr/local/libiconv --libdir=/usr/local/lib
    make && make install
    echo /usr/local/lib >>/etc/ld.so.conf
    ldconfig

    checking "Installation info "
    colo_green "libiconv Installation succeeded"
    popd >/dev/null
    popd >/dev/null
  else
    colo_yellow "warning:/usr/local/libiconv Already exists"
  fi

}
