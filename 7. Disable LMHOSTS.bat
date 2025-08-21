@Echo off
Title Disable LMHOSTS

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Disable LMHOSTS
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables LMHOSTS

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Faster Name Resolution
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling LMHOSTS ...[0m
Reg.exe add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetBT\Parameters" /v "EnableLMHOSTS" /t REG_DWORD /d 0 /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
