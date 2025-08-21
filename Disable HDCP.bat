@Echo off
Title DWM Latency Settings

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Disable HDCP
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables HDCP

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Better Performance

echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling HDCP[0m
for /f %%i in ('wmic path Win32_VideoController get PNPDeviceID^| findstr /L "PCI\VEN_"') do (
    for /f "tokens=3" %%a in ('reg query "HKLM\SYSTEM\ControlSet001\Enum\%%i" /v "Driver"') do (
        for /f %%i in ('echo %%a ^| findstr "{"') do (
             reg add "HKLM\SYSTEM\CurrentControlSet\Control\Class\%%i" /v "RMHdcpKeyglobZero" /t REG_DWORD /d "1" /f > nul 2>&1
             reg add "HKLM\SYSTEM\CurrentControlSet\Control\Class\%%i" /v "RmDisableHdcp22" /t REG_DWORD /d "1" /f > nul 2>&1
             reg add "HKLM\SYSTEM\CurrentControlSet\Control\Class\%%i" /v "RMSkipHdcp22Init" /t REG_DWORD /d "1" /f > nul 2>&1
                   )
                )
             )
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
