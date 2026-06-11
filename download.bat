@echo off
cd /d "%~dp0"

echo [1/2] Downloading usque.exe...
curl -L -o usque.zip "https://github.com/Diniboy1123/usque/releases/download/v3.0.0/usque_3.0.0_windows_amd64.zip" 2>nul
if errorlevel 1 (
    echo usque download failed
    pause
    exit /b 1
)
tar -xf usque.zip usque.exe 2>nul
del usque.zip
echo usque.exe OK

echo [2/2] Downloading sing-box.exe...
curl -L -o sing-box.zip "https://github.com/SagerNet/sing-box/releases/download/v1.14.0-alpha.29/sing-box-1.14.0-alpha.29-windows-amd64.zip" 2>nul
if errorlevel 1 (
    echo sing-box download failed
    pause
    exit /b 1
)
tar -xf sing-box.zip "sing-box-1.14.0-alpha.29-windows-amd64/sing-box.exe" 2>nul
move /y "sing-box-1.14.0-alpha.29-windows-amd64\sing-box.exe" sing-box.exe >nul 2>&1
rmdir /s /q "sing-box-1.14.0-alpha.29-windows-amd64" >nul 2>&1
del sing-box.zip
echo sing-box.exe OK

echo.
echo Done.
pause
