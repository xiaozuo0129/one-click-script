install_nginx() {
  printf "
#######################################################################
#        install nginx-$nginx_ver,Please wait                         #
#######################################################################
"
  if [[ "`ls $install_dir/nginx|wc -l`" == 0  ]]; then

    #install jemalloc
    . ./include/jemalloc.sh
    install_jemalloc

    #install nginx
    yum_download "gcc gcc-c++  jemalloc jemalloc-devel zlib-devel bzip2 perl"
    src_download "$nginx_url $pcre_url $openssl_url"

    pushd ./src >/dev/null
    tar zxf nginx-$nginx_ver.tar.gz
    checking "nginx package"
    tar zxf openssl-$openssl_ver.tar.gz
    checking "openssl package"
    tar zxf pcre-$pcre_ver.tar.gz
    checking "pcre_ver package"

    useradd -s /sbin/nologin www
    mkdir -p /data/wwwlogs/
    mkdir -p /data/wwwroot/default
    echo "nginx Installation succeeded" >/data/wwwroot/default/index.html

    pushd nginx-${nginx_ver} >/dev/null
    ./configure --prefix=$install_dir/nginx --user=www --group=www --with-http_stub_status_module --with-http_sub_module --with-http_v2_module --with-http_ssl_module --with-http_gzip_static_module --with-http_realip_module --with-http_flv_module --with-http_mp4_module --with-openssl=../openssl-${openssl_ver} --with-pcre=../pcre-${pcre_ver} --with-pcre-jit --with-ld-opt=-ljemalloc
    make && make install
    checking nginx_configure

    echo "export PATH=\$PATH:"$install_dir"/nginx/sbin" >>/etc/profile.d/nginx.sh
    source /etc/profile.d/nginx.sh

    rm -rf $install_dir/nginx/conf/nginx.conf
    popd >/dev/null
    rm -rf pcre-${pcre_ver} openssl-${openssl_ver} nginx-${nginx_ver}
    popd >/dev/null
    cp conf/nginx.conf $install_dir/nginx/conf/
    sed -i s@/usr/local@$install_dir@g $install_dir/nginx/conf/nginx.conf
    cp init.d/nginx.service /usr/lib/systemd/system/
    sed -i s@/usr/local@$install_dir@g /usr/lib/systemd/system/nginx.service

    systemctl enable nginx && systemctl start nginx

    checking "Installation info "
    colo_green "nginx Installation succeeded"

  else

    colo_yellow "Error:$install_dir/nginx Already exists"
  fi

}
