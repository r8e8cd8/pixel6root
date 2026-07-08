# 官方线刷包（本地自备，未纳入 Git）

本目录用于存放 **Pixel 6 (oriole)** 官方工厂镜像，体积约 **5GB**，GitHub 无法上传，克隆仓库后需自行下载并解压到此目录。

## 目标版本

| 项目 | 值 |
|------|-----|
| 设备 | Pixel 6 (`oriole`) |
| 构建号 | `tq3a.230901.001` |
| Android | 13 |
| Bootloader | `slider-1.2-9883526` |
| Baseband | `g5123b-116954-230511-B-10112789` |

## 下载

1. 打开 Google 官方镜像页：[Pixel 6 Factory Images](https://developers.google.com/android/images#oriole)
2. 找到 **`tq3a.230901.001`**（2023-09），下载 `image-oriole-tq3a.230901.001.zip`
3. 将 zip 解压到 **本目录**（`pixel6root/oriole-tq3a.230901.001/`）

## 解压后应有结构

```
oriole-tq3a.230901.001/
├── README.md                          ← 本说明（仓库自带）
├── flash-all.bat                      ← 一键线刷脚本
├── flash-all.sh
├── flash-base.sh
├── bootloader-oriole-slider-1.2-9883526.img
├── radio-oriole-g5123b-116954-230511-b-10112789.img
├── image-oriole-tq3a.230901.001.zip   ← 可选保留
└── image-oriole-tq3a.230901.001/
    ├── android-info.txt
    ├── boot.img
    ├── system.img
    └── …（其余分区镜像）
```

## 刷机步骤

在项目根目录执行（需已安装 adb/fastboot 与 Google USB 驱动）：

```bash
adb reboot bootloader
fastboot flashing unlock          # 首次解锁才需要，会清数据
```

```bash
cd oriole-tq3a.230901.001
fastboot flash bootloader --slot=all bootloader-oriole-slider-1.2-9883526.img
flash-all.bat
```

刷完后开启 USB 调试，再继续 `pixel6root.md` 中的 Root 流程。

## 注意

- **不要**把本目录内容提交到 Git；`.gitignore` 已排除，仅保留此 README。
- Bootloader / Baseband 版本必须与上表一致，否则 `flash-all.bat` 可能报错。
- 线刷会清除用户数据，请先备份。
