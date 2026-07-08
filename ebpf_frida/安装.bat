@echo off
setlocal enabledelayedexpansion

:: 脚本说明：推送特定文件到Android设备的/data/local/tmp目录并设置777权限
:: 针对用户提供的文件列表特别优化
:: 需要adb已添加到系统PATH环境变量中
:: 自动排除脚本本身

echo 正在准备推送文件到设备的/data/local/tmp目录...
echo.
echo 以下文件将被处理：
echo 1. frida-server-16.4.8-android-arm64
echo 2. bpftool
echo 3. bpftrace
echo 4. ecapture
echo 5. estrace
echo 6. frida-server
echo.

set "count=0"
set "success=0"
set "failed=0"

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

:: 定义要处理的文件列表（根据用户截图）
set "file_list=frida-server-16.4.8-android-arm64 bpftool bpftrace ecapture estrace frida-server"

:: 处理每个文件
for %%f in (%file_list%) do (
    :: 排除当前脚本文件
    if /i not "%%f"=="%current_script%" (
        set /a count+=1
        echo [!count!] 正在处理: %%f
        
        if exist "%%f" (
            :: 推送文件到设备
            adb push "%%f" /data/local/tmp/
            
            if !errorlevel! equ 0 (
                :: 设置文件权限
                adb shell chmod 777 /data/local/tmp/"%%f"
                
                if !errorlevel! equ 0 (
                    echo 成功: %%f 已推送并设置777权限
                    set /a success+=1
                ) else (
                    echo 警告: %%f 推送成功但设置权限失败
                    set /a failed+=1
                )
            ) else (
                echo 错误: %%f 推送失败
                set /a failed+=1
            )
        ) else (
            echo 错误: 文件 %%f 不存在于当前目录
            set /a failed+=1
        )
        echo.
    )
)

echo 操作完成
echo =====================
echo 总文件数: %count%
echo 成功处理: %success%
echo 失败处理: %failed%
echo =====================

:: 验证文件列表
echo.
echo 设备上的/data/local/tmp目录内容：
adb shell ls -l /data/local/tmp/

echo.
echo 按任意键退出...
pause >nul
endlocal