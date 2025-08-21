@Echo off
Title Disable Autotuning

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Disable Autotuning
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables global autotuning

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Reducing Bufferbloat significantly
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling autotuning...[0m
Netsh int tcp set global autotuning=disabled
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
