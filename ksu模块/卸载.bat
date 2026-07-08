@echo off
setlocal enabledelayedexpansion

:: 检查ADB是否可用
adb version >nul 2>&1
if %errorlevel% neq 0 (
    echo ADB未安装或未添加到系统路径，请先安装ADB并确保其可用。
    pause
    exit /b
)

:: 检查设备是否连接
adb devices | find "device" >nul
if %errorlevel% neq 0 (
    echo 未检测到设备，请确保设备已连接并开启调试模式。
    pause
    exit /b
)

:: 切换到UTF-8编码以支持中文字符
chcp 65001 >nul

echo 正在删除所有KernelSU模块...
adb shell su -c "rm -rf /data/adb/modules/*"

if %errorlevel% neq 0 (
    echo 删除模块失败！
    pause
    exit /b
)

echo 正在清理临时zip文件...
adb shell su -c "rm -f /data/local/tmp/*.zip"

echo 所有KernelSU模块已删除。
echo 建议重启设备使更改生效。
echo 按任意键退出...
pause >nul

:: 恢复默认代码页
chcp 850 >nul