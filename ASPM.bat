@Echo off
Title Disable ASPM

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo                  Disable ASPM
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables Active State Power Management

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - More consistent performance
echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling ASPM...[0m
powercfg /setacvalueindex scheme_current SUB_PCIEXPRESS ASPM 0
reg add "HKLM\SYSTEM\CurrentControlSet\Services\pci\Parameters" /v "ASPMOptOut" /t REG_DWORD /d "1" /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Power\Policy\Settings\PCIExpress" /v "ASPM" /t REG_DWORD /d "0" /f
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
