@echo off
setlocal enabledelayedexpansion
title BME280 Live Monitor - Ctrl+C to stop

set STLINK=C:\Program Files (x86)\STMicroelectronics\STM32 ST-LINK Utility\ST-LINK Utility\ST-LINK_CLI.exe

echo =====================================
echo   BME280 Live Monitor (SWD read)
echo   Press Ctrl+C to exit
echo =====================================
echo.

:loop
for /f "skip=14 tokens=3-18" %%a in ('%STLINK% -c SWD HOTPLUG -r8 0x20000090 30 2^>nul') do (
    set "s="
    for %%x in (%%a %%b %%c %%d %%e %%f %%g %%h %%i %%j %%k %%l %%m %%n %%o %%p) do (
        set /a c=0x%%x 2>nul
        if !c! geq 32 if !c! leq 126 (
            cmd /c exit !c!
            set "s=!s!!=exitcodeAscii!"
        )
    )
    if not "!s!"=="" echo !s!
    goto :wait
)
:wait
timeout /t 2 /nobreak >nul
goto loop
