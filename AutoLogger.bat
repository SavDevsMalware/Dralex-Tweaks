@Echo off
Title Disable AutoLoggers

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                Disable AutoLoggers
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables AutoLoggers

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Reduces Logging
Echo - Improves Latency Slightly

echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling AutoLoggers...[0m
for /f "tokens=*" %%b in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\Autologger"') do ( 
    if /i "%%b" neq "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\WMI\Autologger" ( 
        reg add "%%b" /v "Start" /t REG_DWORD /d 0 /f
    ) 
)
pause
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\EventLog-Application" /v "Start" /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\EventLog-Security" /v "Start" /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\EventLog-System" /v "Start" /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\EventLog-System" /v "Start" /t REG_DWORD /d 1 /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
