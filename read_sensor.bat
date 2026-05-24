@echo off
setlocal enabledelayedexpansion
set STLINK=C:\Program Files (x86)\STMicroelectronics\STM32 ST-LINK Utility\ST-LINK Utility\ST-LINK_CLI.exe
set ADDR=0x20000090

echo ======================================
echo  BME280 SWD Live Monitor
echo  Press Ctrl+C to stop
echo ======================================
echo.

:loop
for /f "skip=12 tokens=2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17 delims= " %%a in ('%STLINK% -c SWD HOTPLUG -r8 %ADDR% 30 2^>^&1') do (
    set "line=%%a %%b %%c %%d %%e %%f %%g %%h %%i %%j %%k %%l %%m %%n %%o %%p"
    if "%%a"=="%ADDR:~2% " goto :decode
)
goto :skip

:decode
set "line=%%a %%b %%c %%d %%e %%f %%g %%h %%i %%j %%k %%l %%m %%n %%o %%p"
set "str="
for %%x in (%line%) do (
    set /a "val=0x%%x"
    if !val! gtr 31 if !val! lss 127 (
        cmd /c exit !val!
        set "str=!str!!=exitcodeAscii!"
    )
)
echo !str!
goto :next

:skip
echo [Reading...]
:next
timeout /t 3 /nobreak >nul
goto loop
