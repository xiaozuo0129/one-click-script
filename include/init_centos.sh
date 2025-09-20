init_centos() {
  setenforce 0
  sed -i 's/^SELINUX=.*$/SELINUX=disabled/' /etc/selinux/config

  #Close firewalld
  if [ "$(systemctl status firewalld | grep running)" != "" ]; then
    systemctl stop firewalld
    systemctl disable firewalld
  fi &&
    if [ "$(getenforce)" != "Disabled" ]; then
      setenforce 0
      sed -i 's/enforcing/disabled/g' /etc/selinux/config
    fi

  colo_green "Synchronization time"
  #Time set
  [ ! -e "/etc/chrony.conf_bk" ] && /bin/mv /etc/chrony.conf{,_bk}
  cat >/etc/chrony.conf <<EFO
server ntp1.aliyun.com minpoll 4 maxpoll 10 iburst
server ntp1.cloud.aliyuncs.com minpoll 4 maxpoll 10 iburst
server s1b.time.edu.cn minpoll 4 maxpoll 10 iburst
server ntp2.aliyun.com minpoll 4 maxpoll 10 iburst
server ntp.ntsc.ac.cn minpoll 4 maxpoll 10 iburst
server cn.ntp.org.cn minpoll 4 maxpoll 10 iburst
server s1c.time.edu.cn minpoll 4 maxpoll 10 iburst

server time1.apple.com minpoll 4 maxpoll 10 iburst
server time1.google.com minpoll 4 maxpoll 10 iburst
stratumweight 0.05
driftfile /var/lib/chrony/drift
rtcsync
makestep 10 3
bindcmdaddress 127.0.0.1
bindcmdaddress ::1
noclientlog
logchange 0.5
logdir /var/log/chrony
EFO
  systemctl restart chronyd
  sleep 10

  #Repo set
  if [ -e "/etc/yum.repos.d/CentOS-Base.repo" ]; then
    /bin/cp /etc/yum.repos.d/CentOS-Base.repo /etc/yum.repos.d/CentOS-Base.repo${now_date}
  else
    pushd /etc/yum.repos.d/ >/dev/null
    wget -O CentOS-Base.repo http://mirrors.aliyun.com/repo/Centos-7.repo
    popd >/dev/null
  fi

  if [ -e "/etc/yum.repos.d/epel.repo" ]; then
    /bin/cp /etc/yum.repos.d/epel.repo /etc/yum.repos.d/epel.repo${now_date}
  else
    pushd /etc/yum.repos.d/ >/dev/null
    wget -O epel.repo http://mirrors.aliyun.com/repo/epel-7.repo
    popd >/dev/null
  fi

  sed -e 's|^mirrorlist=|#mirrorlist=|g' \
    -e 's|^#baseurl=http://mirror.centos.org|baseurl=http://mirrors.tuna.tsinghua.edu.cn|g' \
    -i.bak \
    /etc/yum.repos.d/CentOS-*.repo

  sed -e 's!^metalink=!#metalink=!g' \
    -e 's!^#baseurl=!baseurl=!g' \
    -e 's!//download\.fedoraproject\.org/pub!//mirrors.tuna.tsinghua.edu.cn!g' \
    -e 's!//download\.example/pub!//mirrors.tuna.tsinghua.edu.cn!g' \
    -i /etc/yum.repos.d/epel*.repo

  yum clean all && yum makecache
  #Font set
  echo "PS1=\"\[\e[37;40m\][\[\e[32;40m\]\u\[\e[37;40m\]@\h \[\e[35;40m\]\W\[\e[0m\]]\$"\" >>~/.bashrc && source ~/.bashrc

  # /etc/hosts
  [ "$(hostname -i | awk '{print $1}')" != "127.0.0.1" ] && sed -i "s@127.0.0.1.*localhost@&\n127.0.0.1 $(hostname)@g" /etc/hosts

  # ip_conntrack table full dropping packets
  [ ! -e "/etc/sysconfig/modules/iptables.modules" ] && {
    echo -e "modprobe nf_conntrack\nmodprobe nf_conntrack_ipv4" >/etc/sysconfig/modules/iptables.modules
    chmod +x /etc/sysconfig/modules/iptables.modules
  }
  modprobe nf_conntrack
  modprobe nf_conntrack_ipv4
  echo options nf_conntrack hashsize=131072 >/etc/modprobe.d/nf_conntrack.conf

  # /etc/security/limits.conf
  if [ -e "/etc/security/limits.d/*nproc.conf" ]; then
    rename nproc.conf nproc.conf_bk /etc/security/limits.d/*nproc.conf
  fi

  sed -i '/^# End of file/,$d' /etc/security/limits.conf
  cat >>/etc/security/limits.conf <<EOF
# End of file
* soft nproc 65535
* hard nproc 65535
* soft nofile 65535
* hard nofile 65535
* soft memlock unlimited
* hard memlock unlimited
EOF

  # /etc/sysctl.conf
  [ ! -e "/etc/sysctl.conf_bk" ] && /bin/mv /etc/sysctl.conf{,_bk}
  cat >/etc/sysctl.conf <<EOF
fs.file-max=1000000
net.ipv4.tcp_max_tw_buckets = 6000
net.ipv4.tcp_sack = 1
net.ipv4.tcp_window_scaling = 1
net.ipv4.tcp_rmem = 4096 87380 4194304
net.ipv4.tcp_wmem = 4096 16384 4194304
net.ipv4.tcp_max_syn_backlog = 16384
net.core.netdev_max_backlog = 32768
net.core.somaxconn = 32768
net.core.wmem_default = 8388608
net.core.rmem_default = 8388608
net.core.rmem_max = 16777216
net.core.wmem_max = 16777216
net.ipv4.tcp_timestamps = 1
net.ipv4.tcp_fin_timeout = 20
net.ipv4.tcp_synack_retries = 2
net.ipv4.tcp_syn_retries = 2
net.ipv4.tcp_syncookies = 1
#net.ipv4.tcp_tw_len = 1
net.ipv4.tcp_tw_reuse = 1
net.ipv4.tcp_mem = 94500000 915000000 927000000
net.ipv4.tcp_max_orphans = 3276800
net.ipv4.ip_local_port_range = 1024 65000
net.nf_conntrack_max = 6553500
net.netfilter.nf_conntrack_max = 6553500
net.netfilter.nf_conntrack_tcp_timeout_close_wait = 60
net.netfilter.nf_conntrack_tcp_timeout_fin_wait = 120
net.netfilter.nf_conntrack_tcp_timeout_time_wait = 120
net.netfilter.nf_conntrack_tcp_timeout_established = 3600
EOF
  sysctl -p

  sed -i s@^init_status=.*@init_status=1@g version.txt
}
