
所有命令默认在项目根目录 `pixel6root` 下执行。

### 开不开了：

音量上加关机键

下键

### 刷系统：

> **线刷包不在 Git 仓库里**（约 5GB）。克隆后请先阅读并下载：  
> **`oriole-tq3a.230901.001/README.md`**

下载谷歌官方驱动

https://blog.csdn.net/qq_42663692/article/details/135704736
```bash
adb reboot bootloader
fastboot flashing unlock
```

**`--slot=all`**

- **同时刷入 A/B 两个槽位**（`bootloader_a` 和 `bootloader_b`），确保版本一致。
- 如果不加 `--slot=all`，默认只刷当前激活的槽位（可能导致另一槽位版本不匹配）。

```bash
cd oriole-tq3a.230901.001
fastboot flash bootloader --slot=all bootloader-oriole-slider-1.2-9883526.img
flash-all.bat
```

这里可能需要一点时间

等待出现重启



进入设置，打开关于手机，多次点击版本号

进入系统，开发者选项，打开usb调试

### 刷ksu内核：

安卓版本13，内核版本5.10.157

尝试刷入

```bash
cd root方案
adb reboot bootloader
fastboot boot android13-5.10.157_2023-03-boot.img
```

稍等

出现一个双选就成功，点击try again按键进入fastboot

```bash
cd root方案
adb reboot bootloader
fastboot flash boot android13-5.10.157_2023-03-boot.img
fastboot reboot
```

start进入系统

选择第二个按键，两次

try again
factory data reset



cancel

factory data reset



设置 关于手机 版本号

系统 开发者选项 usb调试



再次开启usb调试

adb install apk\KernelSU_v1.0.5_12081-release.apk

把root权限给shell

### 装frida，ebpf工具，模块：

```bash
cd ebpf_frida
安装.bat
```

或手动：

```bash
cd ebpf_frida
adb push frida-server ecapture estrace /data/local/tmp/
adb shell chmod 777 /data/local/tmp/*
```

```bash
cd ksu模块
安装.bat
```

安装后重启

点击导航栏显示，创建LSP快捷方式

### 设置壁纸

```bash
cd 壁纸
设置.bat
```

或手动：`adb push 壁纸\8e8cd8.png /sdcard/8e8cd8.png`

### 调网络

adb shell settings put global captive_portal_http_url http://connect.rom.miui.com/generate_204
adb shell settings put global captive_portal_https_url https://connect.rom.miui.com/generate_204

### 刷ksu next

给kernelsu next权限

选择修补boot.img再刷入

```bash
cd root方案
选择.bat
# 选择 kernelsu_next_patched_20250507_165411.img
```

### 刷keybox

如果需要更高的设备完整性，可将项目根目录的 `keybox.xml` 推到设备：

```bash
adb push keybox.xml /data/adb/tricky_store/keybox.xml
```

### 

### 网络

将 CA 证书放到项目根目录或 `certs\` 下，再推送：

```bash
adb push reqable-ca.crt /sdcard/
```















