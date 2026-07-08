@echo off
for %%i in (*.apk) do (
  adb install "%%i"
)