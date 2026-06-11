$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "[1/2] Downloading usque.exe..."
Invoke-WebRequest -Uri "https://github.com/Diniboy1123/usque/releases/download/v3.0.0/usque_3.0.0_windows_amd64.zip" -OutFile "usque.zip"
Expand-Archive -Path "usque.zip" -DestinationPath "." -Force
Remove-Item "usque.zip" -Force
Write-Host "usque.exe OK" -ForegroundColor Green

Write-Host "[2/2] Downloading sing-box.exe..."
Invoke-WebRequest -Uri "https://github.com/SagerNet/sing-box/releases/download/v1.14.0-alpha.29/sing-box-1.14.0-alpha.29-windows-amd64.zip" -OutFile "sing-box.zip"
Expand-Archive -Path "sing-box.zip" -DestinationPath "." -Force
Move-Item -Path "sing-box-1.14.0-alpha.29-windows-amd64\sing-box.exe" -Destination "sing-box.exe" -Force
Remove-Item "sing-box-1.14.0-alpha.29-windows-amd64" -Recurse -Force
Remove-Item "sing-box.zip" -Force
Write-Host "sing-box.exe OK" -ForegroundColor Green

Write-Host "`nDone." -ForegroundColor Green
pause
