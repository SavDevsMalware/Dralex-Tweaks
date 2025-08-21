@Echo off
Title Disable NetBIOS

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Disable NetBIOS
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables NetBIOS

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - More consistent performance
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling NetBIOS...[0m
for /f "tokens=*" %i in ('reg query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NetBT\Parameters\Interfaces" /s /f NetbiosOptions ^| find /i "Interfaces\"') do (
echo Modifying NetBIOS setting for: %i
Reg.exe add "%i" /v "NetbiosOptions" /t REG_DWORD /d 2 /f
)
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
