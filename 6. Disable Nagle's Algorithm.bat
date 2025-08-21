@Echo off
Title Disable Nagle's Algorithm

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo             Disable Nagle's Algorithm
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables Nagle's Algorithm

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Lower MS Jitter
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling Nagle's Algorithm...[0m
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\%%i" /v "TCPNoDelay" /t REG_DWORD /d 1 /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
