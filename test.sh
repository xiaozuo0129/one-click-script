#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

cd $(dirname $0)
. ./include/color.sh
. ./include/download_url.sh
. ./include/check_download.sh

#server_ver() {
#  cat version.txt | grep $1 | awk -F "=" '{print $2}'
#}

src_download "$php8_url"
