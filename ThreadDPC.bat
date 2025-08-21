@Echo off
Title Disable Thread DPC

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo               Disable Thread DPC
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables Thread Migration for DPC

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Reduces Latency
Echo - Executes DPC Faster

echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling Thread DPC...[0m
bcdedit /set disabledynamictick yes
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" /v "ThreadDpcEnable" /t REG_DWORD /d "0" /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
