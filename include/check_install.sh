#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

while true; do
  read -e -p "Do you want to install Nginx? [y/n]:" flg_nginx
  if [[ "$flg_nginx" == "y" ]] || [[ "$flg_nginx" == "n" ]]; then
    break
  else
    colo_yellow "Error:plese input y/n"
  fi
done

#check php5
while true; do
  read -e -p "Do you want to install php5? [y/n]:" flg_php5
  if [[ "$flg_php5" == "y" ]] || [[ "$flg_php5" == "n" ]]; then
    break
  else
    colo_yellow "Error:plese input y/n"
  fi
done

#check php7
while true; do
  read -e -p "Do you want to install php7? [y/n]:" flg_php7
  if [[ "$flg_php7" == "y" ]] || [[ "$flg_php7" == "n" ]]; then
    break
  else
    colo_yellow "Error:plese input y/n"
  fi
done

#check php80
while true; do
  read -e -p "Do you want to install php80? [y/n]:" flg_php80
  if [[ "$flg_php80" == "y" ]] || [[ "$flg_php80" == "n" ]]; then
    break
  else
    colo_yellow "Error:plese input y/n"
  fi
done

#check mysql5
while true; do
  read -e -p "Do you want to install mysql8? [y/n]:" flg_mysql5
  if [[ "$flg_mysql5" == "y" ]] || [[ "$flg_mysql5" == "n" ]]; then
    break
  else
    colo_yellow "Error:plese input y/n"
  fi
done

#check mysql8
while true; do
  read -e -p "Do you want to install mysql8? [y/n]:" flg_mysql8
  if [[ "$flg_mysql8" == "y" ]] || [[ "$flg_mysql8" == "n" ]]; then
    break
  else
    colo_yellow "Error:plese input y/n"
  fi
done

#check install location
while true; do
  read -e -p "Please Input Your Installation location {default:$install_dir}" new_dir
  if [[ $new_dir == "" ]]; then
    break
  fi
  if [[ ! $new_dir =~ .*/$ ]] && [[ $new_dir =~ ^/.* ]]; then
    sed -i s@^install_dir.*@install_dir=$new_dir@g version.txt
    [ ! -d $new_dir ] && mkdir -p $new_dir
    install_dir=$new_dir
    break
  else
    colo_yellow "Error:please input location. for example: /usr/local"
  fi
done
