#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# 追加需要内置的插件（make defconfig 时自动补齐依赖）
cat >> .config <<'DIYPKG'
CONFIG_PACKAGE_tailscale=y
CONFIG_PACKAGE_kmod-tun=y
CONFIG_PACKAGE_luci-app-vlmcsd=y
DIYPKG
# 用法说明：需要新增插件时，在下面的 heredoc 里加一行
#   CONFIG_PACKAGE_<包名>=y        编译进固件
#   # CONFIG_PACKAGE_<包名> is not set   从固件里去掉

# 修复：上游 immortalwrt/packages 的 ddns-go(6.17.8) 与 frp(0.72.1) 已要求 go >= 1.26
# 而作者 workflow 里固定的是 kenzok8/golang 1.25 分支，会导致编译报
#   go: ../../go.mod requires go >= 1.26.0 (running go 1.25.14; GOTOOLCHAIN=local)
# 这里把 golang 包换成 1.26 分支（分支已存在，Go 1.26.12）
rm -rf feeds/packages/lang/golang
git clone -q -b 1.27 https://github.com/kenzok8/golang feeds/packages/lang/golang
# 修复2：21.02 源自带的 tailscale 1.32.3 依赖 2022 版 gvisor，新版 Go 下 pkg/gohacks 被 build 约束全部排除
#   build constraints exclude all Go files in .../gvisor@.../pkg/gohacks
# 换成 immortalwrt/packages master 的 tailscale 1.106.5（要求 go >= 1.27.4，与上面的 1.27 分支对应）
rm -rf feeds/packages/net/tailscale
wget -r --no-parent https://cdn.jsdelivr.net/gh/immortalwrt/packages@master/net/tailscale/
cp -rf cdn.jsdelivr.net/gh/immortalwrt/packages@master/net/tailscale feeds/packages/net/tailscale/
rm -rf cdn.jsdelivr.net
find feeds/packages/net/tailscale -name index.html -exec rm {} \;


