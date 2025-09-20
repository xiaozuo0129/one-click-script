#!/bin/bash
# Author:  354155095@qq.com
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

ocs_ver=1.0

printf "
#######################################################################
#        support only CentOS7.x/RedHat7.x                             #
#    gitee:https://gitee.com/meixiaoye0621/one-click-script           #
#######################################################################
"

export PATH=/sbin:/bin:/usr/sbin:/usr/bin:/usr/local/sbin:/usr/local/bin

CURPATH=$(cd "$(dirname "$0")"; pwd)
cd $CURPATH
. ./include/color.sh
. ./include/download.sh
. ./version.txt

now_date=$(date "+%Y%m%d%H%M%S")

version() {
  echo "now version : 1.0"
  echo "updated date : 2022-03-31"
}

#check env
[ $(id -u) != "0" ] && {
  colo_red_light "Error:You must be root to run this script"
  exit 1
}
[ $(uname -r | grep 64) = "" ] && {
  colo_red_light "Error:support only 64 bit system"
  exit 1
}
[ $(uname -r | grep el7) = "" ] && {
  colo_red_light "Error:support only CentOS7.x/RedHat7.x"
  exit 1
}

list_help() {
  version
  echo -e "Usage:   ./install.sh  [parameters]
  --help, -h                  Show this help message, More: https://gitee.com/meixiaoye0621/one-click-script
  --version, -v               Show version info
  --lnmp                      Install All.  default: nginx:$php7_ver,php:$php7_ver,mysql8:$mysql8_ver
  --nginx                     Install Nginx Server.  default: $nginx_ver
  --php5                      Install PHP Server. default: $php5_ver
  --php7                      Install PHP Server. default: $php7_ver
  --php80                     Install PHP Server. default: $php80_ver
  --mysql5                    Install mysql Server. default: $mysql5_ver
  --mysql8                    Install mysql Server. default: $mysql8_ver
  "
}

checking()
{
  if [[ $? != 0 ]]; then
     colo_red_light "Error:$1"
     exit 1
  fi
}

if [[ $# == 0 ]]; then
  . ./include/check_install.sh
fi

while [ $# -gt 0 ]; do
  case "$1" in
  --help|-h)
    list_help
    exit;
    ;;
  --version|-v)
    echo ${ocs_ver}
    exit;
    ;;
  --lnmp)
    flg_nginx="y";
    flg_php7="y";
    flg_mysql8="y";
    shift
    ;;
  --nginx)
    flg_nginx="y"
    shift
    ;;
  --php5)
    flg_php5="y"
    shift
    ;;
  --php7)
    flg_php7="y"
    shift
    ;;
  --php80)
    flg_php80="y"
    shift
    ;;
  --mysql5)
    flg_mysql5="y"
    shift
    ;;
  --mysql8)
    flg_mysql8="y"
    shift
    ;;
  *)
    colo_red_light "Error Parameter ,You Can Usage ./install.sh -h for help"
    exit 1
    ;;
  esac
done

if [[ "$flg_nginx" == "n" ]] && [[ "$flg_php5" == "n" ]] && [[ "$flg_php7" == "n" ]]  && [[ "$flg_php80" == "n" ]] && [[ "$flg_mysql5" == "n" ]] && [[ "$flg_mysql8" == "n" ]] ; then
  exit
  else
    yum_download "bzip2 wget"
    if [ "$init_status" -eq 0 ]; then
      . ./include/init_centos.sh
      init_centos | tee -a $CURPATH/install.log
    fi
fi

if [[ "$flg_nginx" == "y" ]]; then
    . ./include/install_nginx.sh
    install_nginx | tee -a $CURPATH/install.log
fi

if [[ "$flg_php5" == "y" ]]; then
    . ./include/install_php5.sh
    install_php5 | tee -a $CURPATH/install.log
fi

if [[ "$flg_php7" == "y" ]]; then
    . ./include/install_php7.sh
    install_php7  | tee -a $CURPATH/install.log
fi
if [[ "$flg_php80" == "y" ]]; then
    . ./include/install_php80.sh
    install_php80 | tee -a $CURPATH/install.log
fi

if [[ "$flg_mysql5" == "y" ]]; then
    . ./include/install_mysql5.sh
    install_mysql5  | tee -a $CURPATH/install.log
fi

if [[ "$flg_mysql8" == "y" ]]; then
    . ./include/install_mysql8.sh
    install_mysql8  | tee -a $CURPATH/install.log
fi



