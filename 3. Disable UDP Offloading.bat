@Echo off
Title Disable UDP Offloading

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo               Disable UDP Offloading
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables UDP Offloading

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - improve network stability and reliability
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling UDP Offloading...[0m
netsh int udp set global uro=disabled
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
