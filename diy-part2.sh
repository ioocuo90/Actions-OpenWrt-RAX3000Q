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
