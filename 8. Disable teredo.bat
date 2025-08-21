@Echo off
Title Disable teredo

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Disable teredo
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables teredo

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Reduces Unnecessary Network Traffic
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling teredo...[0m
netsh interface teredo set state disabledf
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
