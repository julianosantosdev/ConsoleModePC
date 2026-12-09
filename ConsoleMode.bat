@echo off
:: 1. Close Explorer (if open) and start SteamBigPicure
taskkill /f /im explorer.exe >nul 2>&1
start "" "C:\Program Files (x86)\Steam\steam.exe" -bigpicture

:: 2. Wait 8 seconds until start looping
timeout /t 8 /nobreak >nul

:: 3. loop every two seconds -> if BP is opened, keep explorer closed. 
:verifySteamBPStatus
tasklist /fi "WINDOWTITLE eq Steam Big Picture Mode" 2>nul | find /i "steamwebhelper.exe" >nul
if "%errorlevel%"=="0" (
    timeout /t 2 /nobreak >nul
    goto verifySteamBPStatus
)

:: 4. When BP process ends, start explorer.
start explorer.exe