@echo off
cd /d "%~dp0"
if not exist build mkdir build

for /f "delims=" %%I in ('where odin') do set ODIN_EXE=%%I
for %%I in ("%ODIN_EXE%") do set ODIN_DIR=%%~dpI

set SDL3_DLL=%ODIN_DIR%vendor\sdl3\SDL3.dll

if exist "%SDL3_DLL%" (
    copy /Y "%SDL3_DLL%" "build\" >nul
) else (
    echo WARNING: SDL3.dll not found at %SDL3_DLL%
    echo          Copy it into build\ manually or the exe will fail to start.
)

set SKALD_ROOT=..\Skald

odin build . -collection=gui=%SKALD_ROOT% -debug -out:build\Zame.exe
if errorlevel 1 exit /b 1

if "%~1"=="run" build\Zame.exe