#!/bin/bash
# 设置绝对路径变量
export ARCH=arm64
export KERNEL_DIR=$(pwd)
export CLANG_DIR=~/Desktop/s20/prebuild/clang-r450784d-master/bin
export GCC_DIR=~/Desktop/s20/prebuild/aarch64-linux-android-4.9/bin

# 工具链配置
export CROSS_COMPILE=$GCC_DIR/aarch64-linux-android-
export REAL_CC=$CLANG_DIR/clang
export CLANG_TRIPLE=aarch64-linux-gnu-
export PATH=$PATH:$GCC_DIR:$CLANG_DIR

mkdir out



# 修改数据vendor/x1q_kor_singlex_defconfig

CONFIG_MODULE_SIG=n


# 校验下面的参数
CONFIG_KPROBES=y
CONFIG_IKHEADERS=y
CONFIG_MODULE_SIG=n

# 内核配置选项（defconfig 或 menuconfig）
# CONFIG_KERNELSU=y              # 启用 KernelSU
CONFIG_OVERLAY_FS=y            # 支持 OverlayFS（部分功能依赖）
# CONFIG_PERSISTENT_SUPERBLOCKS=y # 持久化存储支持
# CONFIG_VFS_NAMESPACE=y
CONFIG_SECURITY_SELINUX_DEVELOP=y
CONFIG_SECURITY_SELINUX_PERMISSIVE=y
CONFIG_DEBUG_SECTION_MISMATCH=y

# vendor/x1q_kor_singlex_defconfig路径为arcg/arm64/config/vendor/
# 4.19内核 混编 kernelsu 开启linuxs-header 开启CONFIG_KPROBES支持CONFIG_IKHEADERS支持关闭insmod加载ko文件时的验签 最大程度降低内核的大小

make -j$(nproc) \
     O=out \
     ARCH=$ARCH \
     CC="$REAL_CC" \
     CLANG_TRIPLE=$CLANG_TRIPLE \
     CROSS_COMPILE=$CROSS_COMPILE \
     DTC_EXT=$KERNEL_DIR/tools/dtc \
     CONFIG_BUILD_ARM64_DT_OVERLAY=y \
     vendor/x1q_kor_singlex_defconfig


# vim out/.config


# 添加下面的属性到.config文件中
# 命令修改 make menuconfig

# 修改数据vendor/x1q_kor_singlex_defconfig
# CONFIG_KPROBES=y
# CONFIG_IKHEADERS=y
# CONFIG_MODULE_SIG=n

# 内核配置选项（defconfig 或 menuconfig）
# CONFIG_KERNELSU=y              # 启用 KernelSU
# CONFIG_OVERLAY_FS=y            # 支持 OverlayFS（部分功能依赖）
# CONFIG_PERSISTENT_SUPERBLOCKS=y # 持久化存储支持
# CONFIG_VFS_NAMESPACE=y
# CONFIG_SECURITY_SELINUX_DEVELOP=y
# CONFIG_SECURITY_SELINUX_PERMISSIVE=y
# CONFIG_DEBUG_SECTION_MISMATCH=y



# x1q_chn_hkx_defconfig
# x1q_kor_singlex_defconfig
