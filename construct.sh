#!/usr/bin/bash

if command -v termux-info >/dev/null 2>&1; then
    rm -rf mypackage/usr
    else
        rm -rf mypackage/data
        fi

        #默认设置
        name=nasyt-linux-tool

        #输入读取
        read -p "请输入软件包名字: " name
        read -p "请输入软件包版本: " version

        # 设置正确的权限
        chmod 755 mypackage/DEBIAN
        chmod 755 mypackage/DEBIAN/control  # 控制文件应该是644

        # 如果有其他文件，也设置正确权限
        if [ -f mypackage/DEBIAN/postinst ]; then
            chmod 755 mypackage/DEBIAN/postinst
            fi

            if [ -f mypackage/DEBIAN/prerm ]; then
                chmod 755 mypackage/DEBIAN/prerm
                fi

                if [ -f mypackage/DEBIAN/postrm ]; then
                    chmod 755 mypackage/DEBIAN/postrm
                    fi

                    # 设置脚本文件的权限
                    chmod -R 755 mypackage/usr/
                    chmod -R 755 mypackage/data/

                    echo "权限设置完成！"

                    echo "正在构建中"
                    dpkg-deb -b mypackage "$name"_"$version"_all.deb

                    if [ $? -ne 0 ]; then
                        echo "构建失败"
                        else
                            echo "构建完成"
                            fi