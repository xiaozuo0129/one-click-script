install_php5() {
  printf "
#######################################################################
#        install php-$php5_ver,Please wait                         #
#######################################################################
"
  if [[ "$(ls $install_dir/php | wc -l)" == 0 ]]; then

    #install php
    yum_download "gcc  gcc-c++  openssl openssl-devel libxml2-devel curl-devel libjpeg-devel libpng-devel freetype-devel libicu-devel libmcrypt-devel libxslt-devel"
    src_download "$php5_url"

    pushd ./src >/dev/null
    tar zxf php-$php5_ver.tar.gz
    checking "php package"

    useradd -s /sbin/nologin www
    pushd ./php-$php5_ver

    ./configure    --prefix=/usr/local/php   --with-config-file-path=/usr/local/php/etc   --with-config-file-scan-dir=/usr/local/php/etc/php.d   --with-fpm-user=www   --with-fpm-group=www   --enable-fpm   --enable-opcache   --disable-fileinfo   --with-mysql=mysqlnd   --with-mysqli=mysqlnd   --with-pdo-mysql=mysqlnd   --with-iconv-dir=/usr/local   --with-freetype-dir   --with-jpeg-dir   --with-png-dir   --with-zlib   --with-libxml-dir=/usr   --enable-xml   --disable-rpath   --enable-bcmath   --enable-shmop   --enable-exif   --enable-sysvsem   --enable-inline-optimization   --with-curl   --enable-mbregex   --enable-mbstring   --with-mcrypt   --with-gd   --enable-gd-native-ttf   --with-openssl   --with-mhash   --enable-pcntl   --enable-sockets   --with-xmlrpc   --enable-ftp   --with-xsl   --enable-intl   --with-gettext   --enable-zip   --enable-soap   --disable-debug
    make && make install
    checking php_configure
    popd >/dev/null
    popd >/dev/null

    rm -rf $install_dir/php/etc/php_ini
    cp ./conf/php5.ini $install_dir/php/etc/php.ini
    checking php_ini
    sed -i s@/usr/local@$install_dir@g $install_dir/php/etc/php.ini

    rm -rf $install_dir/php/etc/php-fpm
    cp ./conf/php5-fpm.conf $install_dir/php/etc/php-fpm.conf
    checking php-fpm
    sed -i s@/usr/local@$install_dir@g $install_dir/php/etc/php-fpm.conf

    rm -rf /usr/lib/systemd/system/php-fpm.service
    cp ./init.d/php5-fpm.service /usr/lib/systemd/system/php-fpm.service
    checking php5
    sed -i s@/usr/local@$install_dir@g /usr/lib/systemd/system/php-fpm.service

    echo "export PATH=\$PATH:"$install_dir"/php/sbin" >>/etc/profile.d/php.sh
    echo "export PATH=\$PATH:"$install_dir"/php/bin" >>/etc/profile.d/php.sh
    source /etc/profile.d/php.sh

    systemctl enable php-fpm && systemctl start php-fpm

    checking "php Installation info "
    colo_green "Jemalloc Installation succeeded"

  else

    colo_yellow "Error:$install_dir/php Already exists"
  fi

}
