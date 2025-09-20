#!/bin/bash
# Author:  354155095@qq.om
#
# Notes:  support only CentOS7.x/RedHat7.x
# Project home page:
#       https://gitee.com/meixiaoye0621/one-click-script

install_mysql5() {
  printf "
#######################################################################
#        install mysql-$mysql5_ver,Please wait                         #
#######################################################################
"
  if [ ! -e "$install_dir/mysql5" ]; then
    yum_download ""
    src_download ""
    pushd ./src >/dev/null

    checking "Installation info "
    colo_green "Jemalloc Installation succeeded"
    popd >/dev/null

  else
    colo_yellow "Error:$install_dir/nginx Already exists"
  fi
}

#!/bin/bash
#
cd /root/one-click-script/src

for i in `ls`
do
  md5sum $i > $i.md5
done

input {
  redis {
    host => "127.0.0.1"
    port => 6379
    data_type => "list"
    key => "log"
    db => 0
  }
}

filter {
  grok {
    match => { "message" => "^%{IP:ip} - - \[%{HTTPDATE:log_timestamp}\] %{GREEDYDATA:message}" }
    overwrite => [ "message" ]
#    add_tag => ["my_tag"]
  }

#以日志时间作为timestamp
#  grok {
#    match => {  "message" => "(?<timestamp>%{TIMESTAMP_ISO8601})"  }
#  }
#
#  date {
#    match => [ "timestamp", "ISO8601" ]
#  }
#
#  mutate {
#    remove_field => [ "timestamp" ]
#  }
}

output {
  stdout {
    codec => rubydebug
  }

  if "nginx" in  [tags] {
    elasticsearch {
      hosts => ["https://127.0.0.1:9200"]
      index => "nginx-%{+YYYY.MM.dd}"
      user => "elastic"
      password => "+uui5MtHL98AEopxFIep"
      ssl => true
      cacert => "http_ca.crt"
    }
  }
}
