#!/bin/bash

# ===== 1) Ortam =====
export ARCH=arm64
export SUBARCH=arm64
export ANDROID_MAJOR_VERSION=s
export PLATFORM_VERSION=12

# Clang (sende zaten var)
export CC=clang
export CLANG_TRIPLE=aarch64-linux-gnu-
export CROSS_COMPILE=aarch64-linux-gnu-
export CROSS_COMPILE_ARM32=arm-linux-gnueabi-

# ===== 2) Dizin =====
KERNEL_DIR=$HOME/a33-kernel
OUT_DIR=$KERNEL_DIR/out

mkdir -p $OUT_DIR
cd $KERNEL_DIR || exit 1

# ===== 3) Kernel Kaynağı (Örnek) =====
# Samsung Open Source'tan A33 için indirdiğin kernel buraya açılmış olmalı
# Örn: Kernel kaynak dizininde şimdi Makefile görünmeli

# ===== 4) Defconfig =====
make O=$OUT_DIR a33x_defconfig

# ===== 5) Derleme =====
make -j$(nproc) O=$OUT_DIR \
    CC=clang \
    LD=ld.lld \
    AR=llvm-ar \
    NM=llvm-nm \
    OBJCOPY=llvm-objcopy \
    OBJDUMP=llvm-objdump \
    STRIP=llvm-strip

# ===== 6) Çıktı =====
echo "=============================="
echo "Kernel hazır:"
echo "$OUT_DIR/arch/arm64/boot/Image"
echo "=============================="
