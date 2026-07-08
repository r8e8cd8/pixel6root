@echo off
setlocal enabledelayedexpansion

:: 脚本说明：删除设备上/data/local/tmp目录中与当前目录匹配的文件
:: 自动排除脚本本身

echo 正在清理设备上的/data/local/tmp目录...
echo.

:: 获取当前脚本文件名
for %%I in ("%~f0") do set "current_script=%%~nxI"

:: 检查adb设备是否连接
adb devices | find "device" >nul
if %errorlevel% neq 0 (
    echo 错误：未检测到已连接的Android设备
    echo 请确保:
    echo 1. 设备已通过USB连接
    echo 2. USB调试已启用
    echo 3. adb已添加到系统PATH
    pause
    exit /b 1
)

set "count=0"
set "deleted=0"
set "failed=0"

:: 获取当前目录文件列表（排除脚本本身）
for %%f in (*) do (
    if /i not "%%f"=="%current_script%" (
        set /a count+=1
        echo [!count!] 检查设备上的文件: %%f
        
        :: 检查设备上是否存在该文件
        adb shell test -f /data/local/tmp/"%%f" && (
            echo 发现匹配文件: /data/local/tmp/%%f
            adb shell rm /data/local/tmp/"%%f"
            
            if !errorlevel! equ 0 (
                echo 成功删除: /data/local/tmp/%%f
                set /a deleted+=1
            ) else (
                echo 删除失败: /data/local/tmp/%%f
                set /a failed+=1
            )
        ) || (
            echo 设备上不存在: /data/local/tmp/%%f
        )
        echo.
    )
)

echo 清理完成
echo =====================
echo 检查文件总数: %count%
echo 成功删除: %deleted%
echo 删除失败: %failed%
echo =====================

:: 验证清理结果
echo.
echo 设备上的/data/local/tmp目录内容：
adb shell ls -l /data/local/tmp/

echo.
echo 按任意键退出...
pause >nul
endlocal