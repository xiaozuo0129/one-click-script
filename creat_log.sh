#!/bin/bash
# Author:  354155095@qq.om
#

set_hostname="10.88.37.1"
set_session=1330
log_pinglv=8

startdate="$1"
date1=$(date -d "$1" "+%s")
date2=$(date -d "$2" "+%s")
date_count=$(echo "$date2 - $date1" | bc)
day_m=$(echo "$date_count"/86400 | bc)

for ((sdate = 0; sdate < "$day_m"; sdate++)); do
  now_date=$(echo $(date +%T) | awk -F ':' '{print $1}')
  if [[ $now_date == 01 ]]; then
    sleep 21600
  fi

  if [ $(($RANDOM % 2)) -eq 0 ]; then
    set_user=whjyx
  else
    set_user=root
  fi

  for i in $(seq 1 $log_pinglv); do
    if [ $(($RANDOM % 2)) -eq 0 ]; then
      continue
    fi
    set_session=$(($set_session + 1))
    echo $(date -d "$startdate $sdate days" "+%F")T$(date +%T).0$RANDOM+08:00 ${set_hostname} ${set_session}: %LINEPROTO-5-UPDOWN: Line protocol on Interface FastEthernet0/24, changed state to down >>/opt/$set_hostname.log
    sleep $(($RANDOM / 1000))
    echo $(date -d "$startdate $sdate days" "+%F")T$(date +%T).0$RANDOM+08:00 ${set_hostname} ${set_session}: %LINEPROTO-5-UPDOWN: Interface FastEthernet0/24, changed stateto up >>/opt/$set_hostname.log
    sleep $(($RANDOM / 1000))
  done

done


for i in  `seq 1 50` ; do
  let_time=07:30:30
  let_time=$(date -d "$a  $(($RANDOM / 10000 + 4)) seconds" +"%H:%M:%S")
  echo $a
done
