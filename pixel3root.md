下载卡刷包

下载谷歌官方驱动

https://blog.csdn.net/qq_42663692/article/details/135704736

刷系统:

adb reboot bootloader

flash-all.bat

等待出现重启



面具root

这样的话就是没授权

```shell
adb shell
# adb.exe: device unauthorized.
# This adb server's $ADB_VENDOR_KEYS is not set
# Try 'adb kill-server' if that seems wrong.
# Otherwise check for a confirmation dialog on your device.
```

移动boot.img

```shell
adb push boot.img /sdcard/
```

从面具中修复

拉取

```shell
adb pull /storage/emulated/0/Download/magisk_patched-25200_ufRvr.img
```

刷入

```shell
cd root方案
adb reboot bootloader
fastboot flash boot magisk_patched-25200_bAUq0.img
```

开机成功



拉取面具模块，并安装

```shell
cd 面具模块
# 逐个 push 或在 Magisk 管理器中从本地安装
adb push *.zip /sdcard/Download/
```



安装lsposed框架，使用面具的zygisk-lsposed模块，并开启zygisk，重启生效

安装软件



安装frida

查看系统架构

```shell
adb shell getprop ro.product.cpu.abi
```

查看电脑frida版本

```shell
frida --version
```

将gz文件解压缩，拉到手机上

注意这里是文件夹里面有个文件，把这个文件拉到手机上

更换属性为777可读





配置系统证书和用户证书，电脑版小黄鸟一键安装，配置代理并下载(这一步可能不好整)



也可以电脑上导出证书

直接安装

























```shell
adb shell uname -a
```

```shell
Linux localhost 4.9.337-g5272e4fbd860 #0 SMP PREEMPT Mon Sep 9 17:04:37 UTC 2024 aarch64 Toybox
```

这个4.9.337-g5272e4fbd860就是内核版本号
