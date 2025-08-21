@Echo off
Title DWM Latency Settings

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo               DWM Latency Settings
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Reduces DWM latency and input lag by limiting queued frames and adjusting frame sync

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Better Input-Delay

echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mApply DWM Latency Settings...[0m
reg add "HKLM\SOFTWARE\Microsoft\Windows\DWM" /v "FrameLatency" /t REG_DWORD /d "2" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\DWM" /v "ForceDirectDrawSync" /t REG_DWORD /d "0" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\DWM" /v "MaxQueuedPresentBuffers" /t REG_DWORD /d "1" /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
