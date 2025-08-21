@Echo off
Title Increase TimeCheckInterval

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo            Increase TimeCheckInterval
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Increases Processor Performance Time Check Interval

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Lowers System Latency
echo.
Echo Press any key to Apply...
pause > nul
echo.
echo.
:: Apply Optimization
Echo [92mIncreasing Time Check Interval...[0m
powercfg /setacvalueindex scheme_current 54533251-82be-4824-96c1-47b60b740d00 4d2b0152-7d5c-498b-88e2-34345392a2c5 5000
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit