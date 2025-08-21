@Echo off
Title Setting Network Throttling

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo             Setting Network Throttling
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Setting Network Throttling

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Better Consistent Network Connection
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mSet Network Throttling...[0m
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v "NetworkThrottlingIndex" /t REG_DWORD /d 0xffffffff /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
