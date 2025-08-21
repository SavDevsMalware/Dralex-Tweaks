@Echo off
Title Remove Kernel LA57 Capability

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo            Remove Kernel LA57 Capability
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Removes Kernel LA57 (57-bits 5-level paging) Capability

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Less Paging
Echo - Lower Latency

echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mRemoving Kernel LA57 Capability...[0m
Powershell -C "Get-WindowsCapability -Online -Name Windows.Kernel.LA57* | Remove-WindowsCapability -Online"
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit
