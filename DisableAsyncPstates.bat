@Echo off
Title Disable Async P-States - NVIDIA Optimization

:: Enable colors
Echo [92m

:: Display Header
Echo ====================================================
Echo        Disable Async P-States on NVIDIA GPUs
Echo ====================================================
echo.
:: Description
Echo [94m[DESCRIPTION][0m
Echo Disable Async P-States on Nvidia GPU's
echo.
:: Benefits Card
Echo [93m[BENEFITS][0m
Echo - Improves frame timing
Echo - Enhances responsiveness
Echo - May improve FPS
echo.
Echo Press any key to Apply...
pause > nul
echo.
Set "GPUKey="
For /L %%i in (0,1,9) Do (
    For /F "Tokens=2* Skip=2" %%a in ('Reg.exe Query "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\000%%i" /v "ProviderName" 2^>Nul') Do (
        If /i "%%b"=="NVIDIA" (
            Set "GPUKey=HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\000%%i"
        )
    )
)
If Defined GPUKey (
    Echo [92mDisabling Async P-States...[0m
    reg Add "%GPUKey%" /v "DisableAsyncPstates" /t REG_DWORD /d "1" /f
    Echo [92mSuccessfully applied.[0m
) Else (
    Echo [91mNVIDIA GPU not detected. No changes made.[0m
)
echo.
echo Press Any Key To Open Our Social Media Link :)
    pause > nul
    start https://slat.cc/toxtweaks
exit