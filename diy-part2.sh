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
git clone -q -b 1.26 https://github.com/kenzok8/golang feeds/packages/lang/golang

