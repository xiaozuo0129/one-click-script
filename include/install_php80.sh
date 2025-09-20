install_php80() {
  printf "
#######################################################################
#        install php-$php80_ver,Please wait                         #
#######################################################################
"
  if [[ "$(ls $install_dir/php | wc -l)" == 0 ]]; then
    #install libzip
    . ./include/libzip.sh
    install_libzip

    #install php
    yum_download "gcc  gcc-c++  libxml2-devel  openssl-devel libcurl-devel libpng-devel libjpeg-devel  libsodium-devel freetype-devel libzip libzip-devel sqlite-devel libevent-devel libicu-devel oniguruma-devel libargon2-devel libxslt-devel"
    src_download "$php80_url"

    pushd ./src >/dev/null
    tar zxf php-$php80_ver.tar.gz
    checking "php package"

    useradd -s /sbin/nologin www
    pushd ./php-$php80_ver

    ./configure --prefix=/usr/local/php --with-config-file-path=/usr/local/php/etc --with-config-file-scan-dir=/usr/local/php/etc/php.d --with-fpm-user=www --with-fpm-group=www --enable-fpm --enable-opcache --disable-fileinfo --enable-mysqlnd --with-mysqli=mysqlnd --with-pdo-mysql=mysqlnd --with-iconv --with-freetype --with-jpeg --with-zlib --enable-xml --disable-rpath --enable-bcmath --enable-shmop --enable-exif --enable-sysvsem --with-curl --enable-mbregex --enable-mbstring --with-password-argon2 --with-sodium --enable-gd --with-openssl --with-mhash --enable-pcntl --enable-sockets --enable-ftp --enable-intl --with-xsl --with-gettext --with-zip --enable-soap --disable-debug PKG_CONFIG_PATH=/usr/local/lib/pkgconfig/:

    make && make install
    checking php_configure
    popd >/dev/null
    popd >/dev/null

    rm -rf $install_dir/php/etc/php_ini
    cp ./conf/php80.ini $install_dir/php/etc/php.ini
    checking php_ini
    sed -i s@/usr/local@$install_dir@g $install_dir/php/etc/php.ini

    rm -rf $install_dir/php/etc/php-fpm
    cp ./conf/php80-fpm.conf $install_dir/php/etc/php-fpm.conf
    checking php-fpm
    sed -i s@/usr/local@$install_dir@g $install_dir/php/etc/php-fpm.conf

    rm -rf /usr/lib/systemd/system/php-fpm.service
    cp ./init.d/php80-fpm.service /usr/lib/systemd/system/php-fpm.service
    checking php80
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
