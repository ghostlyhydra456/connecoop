@echo off
setlocal
title Building PS2CoopLauncher
cd /d "%~dp0"
set "OUT=C:\PS2CoopLauncher"
set "LOG=%OUT%\build.log"

echo.
echo  ===== PS2CoopLauncher one-click build =====
echo  (uses the .NET you already have - downloads nothing)
echo.

if not exist "%~dp0PS2CoopLauncher.csproj" (
  echo I can't find PS2CoopLauncher.csproj next to this file.
  echo Right-click the zip, choose Extract All, then run BUILD.bat from the extracted folder.
  pause
  exit /b 1
)

if not exist "%OUT%" mkdir "%OUT%"
echo Build started %date% %time% > "%LOG%"

echo Looking for a .NET SDK on this PC...
set "DOTNET="
set "MAJOR="
for /f "tokens=1,2 delims=|" %%a in ('powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0FindDotnet.ps1"') do (
  set "DOTNET=%%a"
  set "MAJOR=%%b"
)

if "%DOTNET%"=="" (
  echo.
  echo  No .NET SDK 8 or newer was found. You have .NET installed, but it is probably only the
  echo  "runtime", which can run apps but cannot build them.
  echo  Building needs the .NET 8 SDK once: https://dotnet.microsoft.com/download/dotnet/8.0
  echo  ^(or run:  winget install Microsoft.DotNet.SDK.8 ^)
  echo  Nothing was downloaded. Tell me if you would rather not install it and I will find another way.
  echo No SDK found >> "%LOG%"
  pause
  exit /b 1
)

echo Using SDK %MAJOR%: %DOTNET%
echo Using SDK %MAJOR%: %DOTNET% >> "%LOG%"

tasklist /fi "imagename eq PS2CoopLauncher.exe" | find /i "PS2CoopLauncher.exe" >nul
if not errorlevel 1 (
  echo PS2CoopLauncher is running. Close it, then run BUILD.bat again.
  pause
  exit /b 1
)

echo Building... this takes a minute. Please wait.
"%DOTNET%" publish PS2CoopLauncher.csproj -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -p:TargetFramework=net%MAJOR%.0-windows -o "%OUT%" >> "%LOG%" 2>&1
set "RESULT=%errorlevel%"

if not "%RESULT%"=="0" goto failed
if not exist "%OUT%\PS2CoopLauncher.exe" goto failed

powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\PS2CoopLauncher.lnk'); $s.TargetPath='C:\PS2CoopLauncher\PS2CoopLauncher.exe'; $s.WorkingDirectory='C:\PS2CoopLauncher'; $s.Save()"

echo.
echo  ===== DONE =====
echo  Built:     C:\PS2CoopLauncher\PS2CoopLauncher.exe
echo  Shortcut:  PS2CoopLauncher on your Desktop
echo  Logs:      C:\PS2CoopLauncher\build.log and crash.log
echo.
echo  ADD IT TO STEAM:
echo    1. Steam ^> Games ^> Add a Non-Steam Game to My Library
echo    2. Browse and pick  C:\PS2CoopLauncher\PS2CoopLauncher.exe, then Add Selected Programs
echo    3. Right-click it ^> Properties ^> Controller ^> Disable Steam Input
echo.
echo  DONOR SWAP: set inside the app. Pick the donor, choose Online or Hybrid, press LAUNCH.
echo  The bottom left then says  DONOR SWAP: ACTIVE.
echo.
start "" "%OUT%"
pause
exit /b 0

:failed
echo.
echo  ===== BUILD FAILED =====
echo  The error lines:
echo.
findstr /i /c:"error" "%LOG%"
echo.
echo  The full report is saved here:  %LOG%
echo  Send me the contents of that file and I will fix it.
start "" notepad "%LOG%"
pause
exit /b 1
