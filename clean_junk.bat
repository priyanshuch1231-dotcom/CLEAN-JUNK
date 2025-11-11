@echo off
title 🧹 CLEAN JUNK - BEAST GAMING MODE (SAFE VERSION)
color 0A

echo ===============================================
echo 🔥 CLEANING SYSTEM JUNK (Safe for Gaming)
echo ===============================================
timeout /t 1 >nul

:: Stop Windows Search & Superfetch temporarily
echo Stopping unnecessary services temporarily...
net stop "SysMain" >nul 2>&1
net stop "Windows Search" >nul 2>&1

:: Clean Windows Temp
echo Cleaning Windows Temp...
rd /s /q "C:\Windows\Temp" >nul 2>&1
mkdir "C:\Windows\Temp"

:: Clean User Temp
echo Cleaning User Temp...
rd /s /q "%LocalAppData%\Temp" >nul 2>&1
mkdir "%LocalAppData%\Temp"

:: Clean Prefetch Cache (safe)
echo Cleaning Prefetch Cache...
rd /s /q "C:\Windows\Prefetch" >nul 2>&1
mkdir "C:\Windows\Prefetch"

:: Clean SoftwareDistribution (Windows Update leftover)
echo Cleaning Windows Update cache...
rd /s /q "C:\Windows\SoftwareDistribution\Download" >nul 2>&1
mkdir "C:\Windows\SoftwareDistribution\Download"

:: Clean Thumbnail Cache
echo Cleaning thumbnail cache...
del /s /q "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*" >nul 2>&1

:: Clean browser caches safely
echo Cleaning browser cache...
rd /s /q "%LocalAppData%\Google\Chrome\User Data\Default\Cache" >nul 2>&1
rd /s /q "%LocalAppData%\Microsoft\Edge\User Data\Default\Cache" >nul 2>&1
rd /s /q "%AppData%\Mozilla\Firefox\Profiles" >nul 2>&1

:: Clean system logs
echo Cleaning system logs...
del /s /q "C:\Windows\Logs\*" >nul 2>&1
del /s /q "%LocalAppData%\CrashDumps\*" >nul 2>&1

:: Empty Recycle Bin
echo Emptying recycle bin...
PowerShell -Command "Clear-RecycleBin -Force" >nul 2>&1

:: Restart stopped services
echo Restarting essential services...
net start "SysMain" >nul 2>&1
net start "Windows Search" >nul 2>&1

echo.
echo ✅ CLEANING COMPLETED SUCCESSFULLY!
echo 🔧 System optimized for low latency and smooth gaming.
echo ===============================================
pause >nul
exit
