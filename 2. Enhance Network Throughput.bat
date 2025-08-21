@Echo off
Title Setting FastSendDatagramThreshold

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo         Setting FastSendDatagramThreshold
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Enhance Network Throughput

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - More consistent Network performance
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mSetting FastSendDatagramThreshold...[0m
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\AFD\Parameters" /v "DefaultReceiveWindow" /t REG_DWORD /d 64000 /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
