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

:: 获取所有已安装的模块
echo [INFO] 正在获取已安装的 Magisk 模块列表...
%ADB_PATH% shell "su -c ls /data/adb/modules" > modules.txt

:: 检查是否有模块
set "has_modules=0"
for /f "delims=" %%i in (modules.txt) do (
    if not "%%i"=="" set "has_modules=1"
)

if %has_modules% equ 0 (
    echo [INFO] 设备上没有安装任何 Magisk 模块
    del modules.txt
    pause
    exit /b 0
)

:: 更有效的卸载方式 - 使用Magisk内置功能
echo [UNINSTALL] 正在使用Magisk内置功能卸载所有模块...
%ADB_PATH% shell "su -c magisk --remove-modules"

:: 或者替代方案：直接删除模块目录
:: %ADB_PATH% shell "su -c rm -rf /data/adb/modules/*"

:: 清理临时文件
del modules.txt

echo [INFO] 所有模块已卸载，正在重启设备...
%ADB_PATH% reboot
echo [DONE] 操作完成！
pause