@echo off
chcp 65001 >nul
setlocal

set "REGKEY=HKCU\Software\Classes\Directory\Background\shell\CompressImages50"
set "SCRIPT=%USERPROFILE%\.local\bin\tojpeg.bat"

:MENU
cls
echo.
echo  ================================
echo       图片压缩右键菜单管理
echo  ================================
echo.
echo  1. 安装
echo  2. 卸载
echo  0. 退出
echo.
set /p choice=请选择：

if "%choice%"=="1" goto INSTALL
if "%choice%"=="2" goto UNINSTALL
if "%choice%"=="0" exit /b
goto MENU

:INSTALL
echo.
if not exist "%SCRIPT%" (
    echo [ERROR] 找不到脚本：
    echo %SCRIPT%
    pause
    goto MENU
)

reg add "%REGKEY%" /v MUIVerb /t REG_SZ /d "压缩图片50%%" /f
reg add "%REGKEY%" /v Icon /t REG_SZ /d "imageres.dll,-5357" /f
reg add "%REGKEY%\command" /ve /t REG_SZ /d "\"%SCRIPT%\" \"%%V\"" /f

echo.
echo [OK] 安装完成。
pause
goto MENU

:UNINSTALL
reg delete "%REGKEY%" /f

echo.
echo [OK] 卸载操作完成。
pause
goto MENU