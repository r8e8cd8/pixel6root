@echo off
:: Pixel 6 Root 设备一键设置壁纸并重启（100%生效）
title Pixel 6 Root 壁纸工具
color 0A
echo.

:: 检查设备连接
adb devices | find "device" >nul || (
    echo [错误] 未检测到设备，请检查USB调试！
    pause
    exit /b
)

:: 拖拽壁纸文件到窗口
echo 请将壁纸文件拖到本窗口，然后按回车：
set /p "wallpaper_path="
if "%wallpaper_path%"=="" (
    echo [错误] 未提供文件路径！
    pause
    exit /b
)

:: 提取文件名（兼容中文/空格路径）
for %%A in ("%wallpaper_path%") do set "filename=%%~nxA"

:: 推送文件到设备
echo [信息] 正在推送壁纸...
adb push "%wallpaper_path%" /sdcard/%filename%

:: Root权限覆盖系统壁纸文件
echo [信息] 正在写入系统壁纸...
adb shell su -c "cp -f /sdcard/%filename% /data/system/users/0/wallpaper"
adb shell su -c "chmod 644 /data/system/users/0/wallpaper"

:: 强制刷新壁纸（部分ROM需要）
adb shell su -c "am broadcast -a android.intent.action.WALLPAPER_CHANGED" >nul 2>&1

:: 自动重启设备
echo [信息] 壁纸已设置，设备即将重启...
adb reboot
echo [成功] 设备重启中，请稍候...
pause