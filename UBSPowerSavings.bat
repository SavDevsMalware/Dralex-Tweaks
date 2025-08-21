@Echo off
Title Disable USB Power Savings

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo          Disable USB Power Savings
Echo ====================================================

echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disables The Power Savings of All USB Devices

echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Reduces Input-Delay

echo.
Echo Press any key to Apply...
pause > nul
echo.
:: Apply Optimization
Echo [92mDisabling USB Power Savings...[0m
setlocal EnableExtensions DisableDelayedExpansion
powershell -noprofile -executionpolicy bypass -c "$power_device_enable = Get-WmiObject MSPower_DeviceEnable -Namespace root\wmi; $usb_devices = @(\"Win32_USBController\", \"Win32_USBControllerDevice\", \"Win32_USBHub\"); foreach ($power_device in $power_device_enable) { $instance_name = $power_device.InstanceName.ToUpper(); foreach ($device in $usb_devices) { foreach ($hub in Get-WmiObject $device) { $pnp_id = $hub.PNPDeviceID; if ($instance_name -like \"$pnp_id\") { $power_device.enable = $False; $power_device.psbase.put(); }}}}"
endlocal
Echo [92mSuccessfully applied.[0m

echo.
echo Press Any Key To Open Our Social Media Link :)
pause > nul
start https://slat.cc/toxtweaks
exit