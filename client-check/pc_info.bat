@echo off
set "REPORT=%~dp0pc_report.txt"

echo ============================================================
echo Computer Diagnostics
echo ============================================================
echo.
echo Collecting data, please wait...

>"%REPORT%" echo ============================================================
>>"%REPORT%" echo Computer Diagnostics
>>"%REPORT%" echo ============================================================
>>"%REPORT%" echo.

echo --- Operating System ---
echo --- Operating System --->>"%REPORT%"
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Version"') do (
    echo Version: %%A
    echo Version: %%A>>"%REPORT%"
)

echo.
echo --- CPU ---
echo --- CPU --->>"%REPORT%"
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_Processor).Name"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)

echo.
echo --- Memory ---
echo --- Memory --->>"%REPORT%"
for /f "tokens=1,2" %%A in ('powershell -NoProfile -Command "$os = Get-CimInstance Win32_OperatingSystem; $t = [math]::Round($os.TotalVisibleMemorySize / 1048576); $f = [math]::Round($os.FreePhysicalMemory / 1048576); Write-Output \"$t $f\""') do (
    echo Total: %%A GB
    echo Total: %%A GB>>"%REPORT%"
    echo Free: %%B GB
    echo Free: %%B GB>>"%REPORT%"
)

echo.
echo --- Disk C ---
echo --- Disk C --->>"%REPORT%"
for /f "tokens=1,2" %%A in ('powershell -NoProfile -Command "$d = Get-CimInstance Win32_LogicalDisk -Filter \"DeviceID='C:'\"; $t = [math]::Round($d.Size / 1073741824); $f = [math]::Round($d.FreeSpace / 1073741824); Write-Output \"$t $f\""') do (
    echo Total: %%A GB
    echo Total: %%A GB>>"%REPORT%"
    echo Free: %%B GB
    echo Free: %%B GB>>"%REPORT%"
)

echo.
echo --- Installed Programs ---
echo --- Installed Programs --->>"%REPORT%"
echo Searching for programs...
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*, HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* | Where-Object {$_.DisplayName} | Select-Object -ExpandProperty DisplayName | Sort-Object -Unique"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)

echo.
echo ============================================================
echo Report saved to pc_report.txt
echo ============================================================
>>"%REPORT%" echo.
>>"%REPORT%" echo ============================================================
>>"%REPORT%" echo Report saved.
>>"%REPORT%" echo ============================================================

pause
