#!/bin/bash

# 提前设置环境变量设置环境变量
export ARCH=arm64
export KERNEL_DIR=$(pwd)
export CLANG_PATH=~/Desktop/s20/prebuild/clang-r450784d-master/bin/clang
export GCC_PATH=~/Desktop/s20/prebuild/aarch64-linux-android-4.9/bin/aarch64-linux-android-


#忽略告警
# ./scripts/config --disable WERROR

# dmesg | grep -E "ksud|SELinux|avc" > /sdcard/ksud_dmesg.log

# # 会清楚config，少用
# make mrproper

# 编译命令
make -j$(nproc) \
     O=out \
     ARCH=$ARCH \
     CC="$CLANG_PATH" \
     KCFLAGS="-Wno-error=frame-address -Wno-error=strict-prototypes -Wno-error=unused-but-set-variable -gdwarf-4" \
     CLANG_TRIPLE=aarch64-linux-gnu- \
     CROSS_COMPILE=$GCC_PATH \
     DTC_EXT=$KERNEL_DIR/tools/dtc \
     CONFIG_BUILD_ARM64_DT_OVERLAY=y \
     LLVM=1 \
     LLVM_IAS=1





