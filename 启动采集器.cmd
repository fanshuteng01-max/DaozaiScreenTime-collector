@echo off
chcp 65001 >nul
setlocal
set "EXE=%~dp0dist\DaozaiScreenTime.exe"
if not exist "%EXE%" set "EXE=%~dp0DaozaiScreenTime.exe"
if not exist "%EXE%" (
  echo 未找到 dist\DaozaiScreenTime.exe 或同目录的 DaozaiScreenTime.exe。
  echo 请先双击 build.cmd 编译（需要 .NET 11 SDK），或从 GitHub Releases 下载发布包并解压。
  pause
  exit /b 1
)
start "" "%EXE%"
exit /b
