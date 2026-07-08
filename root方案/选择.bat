@echo off
setlocal enabledelayedexpansion

:: 设置颜色
color 0A
title 镜像刷入工具

:: 检查ADB和Fastboot是否可用
where adb >nul 2>&1 || (
    echo 错误：未找到adb命令，请确保Android SDK工具已添加到PATH环境变量
    pause
    exit /b 1
)

where fastboot >nul 2>&1 || (
    echo 错误：未找到fastboot命令，请确保Android SDK工具已添加到PATH环境变量
    pause
    exit /b 1
)

:main
cls
echo ================================================
echo           镜像刷入工具 v1.1
echo ================================================
echo.
echo 当前目录: %cd%
echo.

:: 查找当前目录中的img文件
set count=0
set "imgList="

echo 检测到的镜像文件:
for %%f in (*.img) do (
    set /a count+=1
    echo   !count!. %%f
    set "imgList=!imgList! %%f"
)

if %count% equ 0 (
    echo 未找到任何.img文件!
    pause
    exit /b 1
)

echo.
echo ================================================
echo.

:: 用户选择镜像
:select_img
set /p "choice=请选择要刷入的镜像编号 (1-%count%)，或输入q退出: "
if /i "!choice!"=="q" exit /b 0

:: 验证输入
if not defined choice goto select_img
set /a "choice=!choice!" 2>nul || goto select_img
if !choice! lss 1 if !choice! gtr %count% goto select_img

:: 获取选中的文件名
set index=0
for %%f in (%imgList%) do (
    set /a index+=1
    if !index! equ !choice! set "selectedImg=%%f"
)

:: 确认操作
:confirm
cls
echo ================================================
echo           即将刷入镜像
echo ================================================
echo.
echo 选择的镜像: %selectedImg%
echo.
echo 将执行以下操作:
echo 1. adb reboot bootloader
echo 2. fastboot flash boot %selectedImg%
echo 3. fastboot reboot
echo.
set /p "confirm=确认刷入? (y/n): "
if /i "!confirm!"=="y" goto flash
if /i "!confirm!"=="n" goto main
goto confirm

:flash
echo.
echo 正在重启设备到bootloader模式...
adb reboot bootloader
if errorlevel 1 (
    echo 错误：无法重启到bootloader模式
    pause
    goto main
)

:: 等待设备进入fastboot模式
echo.
echo 等待设备进入fastboot模式...
ping -n 5 127.0.0.1 >nul

echo.
echo 正在刷入 %selectedImg% 到 boot 分区...
fastboot flash boot %selectedImg%

if errorlevel 1 (
    echo.
    echo 刷入失败!
) else (
    echo.
    echo 刷入成功!
)

echo.
echo 正在重启设备...
fastboot reboot

echo.
echo 操作完成!
pause
goto main