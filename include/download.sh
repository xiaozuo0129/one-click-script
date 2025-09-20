#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

yum_download() {
  for i in $1; do
    yum install -y $i
  done
}

#url_pakeage()
#{
#  echo $1|awk -F "/" '{print $NF}'
#}

src_download() {
  for i in $1; do
    tmp_page=$(echo $i | awk -F "/" '{print $NF}')
    if [ ! -e "$CURPATH/src/$tmp_page" ]; then
      wget -P ./src/ $1 --no-check-certificate
      check_md5
    else
      check_md5
    fi
  done
}

check_md5() {
  if [ -f "$CURPATH/src/${tmp_page}.md5" ]; then
    pushd ./src >/dev/null
    md5sum -c ${tmp_page}.md5
    if [ $? -eq 0 ]; then
      popd >/dev/null
      continue
    else
      colo_red_light "download error : $i"
      popd >/dev/null
      exit 1
    fi
  else
    colo_yellow "$CURPATH/src/${tmp_page}.md5 not found"
  fi
}
