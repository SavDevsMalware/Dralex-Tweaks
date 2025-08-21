@Echo off
Title Flush DNS Cache

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Flush DNS Cache
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Flush DNS Cache

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Improve Network Connectivity
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mFlush DNS Cache...[0m
ipconfig /flushdns
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
