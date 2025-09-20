install_php7() {
  printf "
#######################################################################
#        install php-$php7_ver,Please wait                         #
#######################################################################
"
  if [[ "$(ls $install_dir/php | wc -l)" == 0 ]]; then
    #install libzip
    . ./include/libzip.sh
    install_libzip

    #install php
    yum_download "libicu-devel sqlite-devel oniguruma oniguruma-devel libwebp-devel  gcc  gcc-c++  libxml2-devel  openssl-devel libcurl-devel libpng-devel libjpeg-devel  libsodium-devel freetype-devel libzip libzip-devel"
    src_download "$php7_url"

    pushd ./src >/dev/null
    tar zxf php-$php7_ver.tar.gz
    checking "php package"

    useradd -s /sbin/nologin www
    pushd ./php-$php7_ver

    ./configure --prefix=$install_dir/php --with-config-file-path=$install_dir/php/etc --enable-fpm --with-fpm-user=www --with-fpm-group=www --enable-mysqlnd --with-mysqli=mysqlnd --with-pdo-mysql=mysqlnd --with-iconv-dir --with-freetype --with-jpeg --with-zlib --with-libxml --enable-xml --disable-rpath --enable-bcmath --enable-shmop --enable-sysvsem --enable-inline-optimization --with-curl --enable-mbregex --enable-mbstring --enable-intl --enable-ftp --enable-gd --with-openssl --with-mhash --enable-pcntl --enable-sockets --with-xmlrpc --enable-soap --with-gettext --disable-fileinfo --enable-opcache --with-sodium=/usr/local/libsodium --with-webp --with-zip

    make && make install
    checking php_configure
    popd >/dev/null
    popd >/dev/null

    rm -rf $install_dir/php/etc/php_ini
    cp ./conf/php7.ini $install_dir/php/etc/php.ini
    checking php_ini
    sed -i s@/usr/local@$install_dir@g $install_dir/php/etc/php.ini

    rm -rf $install_dir/php/etc/php-fpm
    cp ./conf/php7-fpm.conf $install_dir/php/etc/php-fpm.conf
    checking php-fpm
    sed -i s@/usr/local@$install_dir@g $install_dir/php/etc/php-fpm.conf

    rm -rf /usr/lib/systemd/system/php-fpm.service
    cp ./init.d/php7-fpm.service /usr/lib/systemd/system/php-fpm.service
    checking php7
    sed -i s@/usr/local@$install_dir@g /usr/lib/systemd/system/php-fpm.service

    echo "export PATH=\$PATH:"$install_dir"/php/sbin" >>/etc/profile.d/php.sh
    echo "export PATH=\$PATH:"$install_dir"/php/bin" >>/etc/profile.d/php.sh
    source /etc/profile.d/php.sh

    systemctl enable php-fpm && systemctl start php-fpm

    checking "php Installation info "
    colo_green "php Installation succeeded"

  else

    colo_yellow "Error:$install_dir/php Already exists"
  fi

}
