@echo off
title Local AI Server - Setup
echo.
echo  ============================================================
echo   Local AI Server - Setup
echo   Downloading and installing. This needs internet and no admin
echo   rights. Please keep this window open.
echo  ============================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; try { [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $z=Join-Path $env:TEMP 'lais.zip'; $d=Join-Path $env:TEMP 'lais'; Write-Host '  Downloading...'; Invoke-WebRequest -UseBasicParsing 'https://github.com/autolistsweb/localaiserver/releases/latest/download/LocalAIServer.zip' -OutFile $z; if (Test-Path $d) { Remove-Item $d -Recurse -Force }; Expand-Archive $z $d -Force; & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $d 'Install.ps1'); exit $LASTEXITCODE } catch { Write-Host ('  Could not download: ' + $_.Exception.Message) -ForegroundColor Red; Write-Host '  Check your internet connection and run Setup again.' -ForegroundColor Yellow; exit 1 }"
if errorlevel 1 pause
