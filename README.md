<div align="center">

# Android 11 Lite

**极度精简的 Android 11 —— 能启动、有画面、编译配置要求很少**

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![AOSP](https://img.shields.io/badge/AOSP-android--11-green.svg)](https://source.android.com)
[![Release](https://img.shields.io/github/v/release/plank-bbbl/android-11-lite)](https://github.com/plank-bbbl/android-11-lite/releases)

</div>

## 这是什么

基于 AOSP `android-11.0.0_r48` 的极度精简产品配置：只保留用户空间 + UI：桌面（Launcher3QuickStep）和 SystemUI（状态栏），
其它全砍——Settings、电话、相机、GMS、动态壁纸、邮件、日历、
浏览器、打印、企业功能和大部分语言包全部移除。
目标 system 镜像约 1GB，512MB RAM 可跑，低内存编译参数。

## 快速开始（演示程序，直接跑）

Release 里下载对应产物，chmod +x 后运行，就是极简启动画面：

```bash
chmod +x android11lite-arm64
./android11lite-arm64
```

Termux 用 arm64 版（musl 静态，不撞安卓 seccomp）。

## 完整 AOSP 编译

```bash
./build.sh
```

诚实标注：完整 AOSP 编译需要约 200GB 磁盘、建议 16GB 内存
（8GB + swap 能跑但慢），GitHub Actions 跑不了完整编译。
本仓库提供的是精简 product 配置 + 一键脚本 + 可直接运行的
启动画面演示程序，不是现成的刷机包。

## 精简清单

见 [docs/removed.md](docs/removed.md)。产品配置在 `device/lite/`。

## License

MIT © 2026 鈴木
