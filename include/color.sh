#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

colo_green() {
  echo -e "\e[32;40m $1 \e[37;40m"
}

colo_red() {
  echo -e "\033[31m $1 \033[0m"
}

colo_blue() {
  echo -e "\033[34m $1 \033[0m"
}

colo_yellow() {
  echo -e "\033[33m $1 \033[0m"
}

colo_red_light() {
  echo -e "\033[5;31m $1 \033[0m"
}



