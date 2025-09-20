#!/bin/bash
# Author:  354155095@qq.om
# gitee:  https://gitee.com/meixiaoye0621/one-click-script
#
# Notes:  support only CentOS7.x/RedHat7.x
#

CURPATH=$(
  cd "$(dirname "$0")"
  pwd
)
cd $CURPATH
. ./include/color.sh
. ./include/check_download.sh
. ./version.txt

for i in $(cat version.txt | grep -v "^#" | grep -v "^$" | awk -F '=' '{print $1}'); do
  result=$(eval echo '$'$i)
  echo ${result} | tee -a $CURPATH/install.log
done
