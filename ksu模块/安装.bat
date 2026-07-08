@echo off
setlocal enabledelayedexpansion

:: 获取脚本所在目录
set "SCRIPT_DIR=%~dp0"

:: 检查ADB是否可用
adb version >nul 2>&1
if %errorlevel% neq 0 (
    echo ADB未安装或未添加到系统路径，请先安装ADB并确保其可用。
    pause
    exit /b
)

:: 检查设备是否连接
adb devices >nul 2>&1
if %errorlevel% neq 0 (
    echo 未检测到设备，请确保设备已连接并开启调试模式。
    pause
    exit /b
)

:: 切换到UTF-8编码以支持中文字符
chcp 65001 >nul

:: 获取与脚本同级的zip文件
for %%f in ("%SCRIPT_DIR%*.zip") do (
    set "ZIP_FILE=%%f"
    set "ZIP_FILE_NAME=%%~nxf"
    echo 正在推送文件: !ZIP_FILE_NAME!
    adb push "!ZIP_FILE!" /data/local/tmp/!ZIP_FILE_NAME!
    if %errorlevel% neq 0 (
        echo 文件推送失败: !ZIP_FILE_NAME!
        pause
        exit /b
    )
    echo 文件推送成功: !ZIP_FILE_NAME!
    echo 正在安装模块: !ZIP_FILE_NAME!
    adb shell su -c "/data/adb/ksu/bin/ksud module install /data/local/tmp/!ZIP_FILE_NAME!"
    if %errorlevel% neq 0 (
        echo 模块安装失败: !ZIP_FILE_NAME!
        pause
        exit /b
    )
    echo 模块安装成功: !ZIP_FILE_NAME!
)

:: 恢复默认代码页
chcp 850 >nul

echo 所有操作已完成。
echo 按任意键退出...
pause >nul