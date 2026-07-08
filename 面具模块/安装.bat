@echo off
:: 设置 ADB 路径（如果未全局配置）
set ADB_PATH="adb.exe"

:: 检查设备是否连接
%ADB_PATH% devices | find "device" >nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] 未检测到设备，请连接设备并开启USB调试！
    pause
    exit /b 1
)

:: 检查 root 权限
%ADB_PATH% shell "su -c id" | find "uid=0" >nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] 设备未获取 root 权限或 Magisk 未正确安装！
    pause
    exit /b 1
)

:: 设备存储路径（临时存放模块）
set DEVICE_PATH="/sdcard/Download/"

:: 遍历当前目录所有 .zip 文件
echo [INFO] 正在扫描当前目录下的 Magisk 模块...
for %%f in (*.zip) do (
    echo [INSTALL] 正在安装 %%f...
    %ADB_PATH% push "%%f" %DEVICE_PATH%
    %ADB_PATH% shell "su -c magisk --install-module %DEVICE_PATH%%%f"
    %ADB_PATH% shell "rm %DEVICE_PATH%%%f"
    echo [OK] %%f 安装完成！
)

echo [INFO] 所有模块安装完成，正在重启设备...
%ADB_PATH% reboot
echo [DONE] 操作完成！
pause