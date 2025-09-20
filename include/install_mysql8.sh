install_mysql8() {
  printf "
#######################################################################
#                 install mysql-$mysql8_ver,Please wait                #
#######################################################################
"
  if [[ "`ls $install_dir/mysql|wc -l`" == 0  ]]; then

    #install jemalloc
    . ./include/jemalloc.sh
    install_jemalloc

    #install mysql8
    mkdir -p  $install_dir/mysql
    mkdir -p  $mysql_data_dir/mysql
    yum_download "libaio libaio-devel"
    src_download "$mysql8_url"

    colo_green "tar mysql"
    tar xf ./src/mysql-$mysql8_ver-linux-glibc${glibc_ver}-x86_64.tar.xz -C ./
    checking tar_mysql
    mv mysql-$mysql8_ver-linux-glibc${glibc_ver}-x86_64/* $install_dir/mysql/

    useradd -M -s /sbin/nologin mysql
    chown -R mysql:mysql $mysql_data_dir/mysql/
    sed -i "s@/usr/local/mysql@${install_dir}/mysql@g" ${install_dir}/mysql/bin/mysqld_safe

    colo_green "mysql initialize"

    $install_dir/mysql/bin/mysqld --initialize-insecure --user=mysql --basedir=$install_dir/mysql --datadir=$mysql_data_dir/mysql
    checking mysql_initialize

    if [ -f /etc/my.cnf ]; then
        mv /etc/my.cnf /etc/my.cnf.$now_date
    fi

    /usr/bin/cp  ./conf/my.cnf /etc/
    sed -i s@/usr/local@$install_dir@g /etc/my.cnf
    sed -i s@/data@$mysql_data_dir@g /etc/my.cnf

    if [ -f /etc/init.d/mysqld ]; then
        mv /etc/init.d/mysqld /etc/init.d/mysqld.$now_date
    fi
    /usr/bin/cp $install_dir/mysql/support-files/mysql.server /etc/init.d/mysqld
    sed -i s@/usr/local@$install_dir@g /etc/init.d/mysqld
    sed -i s@/data@$mysql_data_dir@g /etc/init.d/mysqld
    chmod +x /etc/init.d/mysqld

    if [ -f /run/systemd/generator.late/mysqld.service ]; then
        mv /run/systemd/generator.late/mysqld.service /run/systemd/generator.late/mysqld.service.$now_date
    fi
    cp ./init.d/mysqld.service /run/systemd/generator.late/


    echo "export PATH=\$PATH:"$install_dir"/mysql/bin" >>/etc/profile.d/mysql.sh
    source /etc/profile.d/mysql.sh

    systemctl start mysqld && systemctl enable mysqld

    checking "mysql Installation info"
    colo_green "mysql Installation succeeded"

  else
    colo_yellow "Error:$install_dir/mysql Already exists"
  fi
}
