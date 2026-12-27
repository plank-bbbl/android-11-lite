#!/bin/bash
set -e
# Android 11 Lite one-click build (low-memory friendly)
# Full AOSP needs ~200GB disk, 16GB RAM recommended (8GB + swap works, slow)
mkdir -p aosp && cd aosp
repo init -u https://android.googlesource.com/platform/manifest -b android-11.0.0_r48 --depth=1
repo sync -c -j4 --no-tags --no-clone-bundle
cp -r ../device/lite device/lite
source build/envsetup.sh
lunch lite-userdebug
export USE_CCACHE=1 CCACHE_DIR=$HOME/.ccache
make -j$(nproc) WITHOUT_CHECK_API=true
echo "Done: out/target/product/lite/"
