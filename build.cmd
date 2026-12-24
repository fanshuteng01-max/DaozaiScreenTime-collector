@echo off
chcp 65001 >nul
cd /d "%~dp0"
dotnet build "src\DaozaiScreenTime.csproj" -c Release
if errorlevel 1 (
  echo 编译失败，请确认已安装 .NET 11 SDK。
  pause
  exit /b 1
)
if exist "dist" rd /s /q "dist"
mkdir "dist"
for %%F in (DaozaiScreenTime.exe DaozaiScreenTime.dll DaozaiScreenTime.deps.json DaozaiScreenTime.runtimeconfig.json) do copy /Y "src\bin\Release\net11.0\%%F" "dist\" >nul
echo.
echo 编译完成：dist\DaozaiScreenTime.exe，双击「启动采集器.cmd」即可运行。
pause