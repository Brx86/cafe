@echo off
chcp 65001 >nul
setlocal

if "%~1"=="" (
    set "TARGET=%CD%"
) else (
    set "TARGET=%~1"
)

cd /d "%TARGET%" || (
    echo [ERROR] 无法进入目录：%TARGET%
    pause
    exit /b 1
)

echo ========================================
echo 图片压缩 50%%
echo 目录：%CD%
echo ========================================
echo.
fd -tf -e jpg -e png | rush -j 8 -k "ffmpeg -i \"{}\" -loglevel quiet -vf \"scale=iw/2:-1\" -q:v 1 \"{.}.jpeg\" && echo {}"
echo.
echo ========================================
echo 处理结束
echo ========================================
pause
