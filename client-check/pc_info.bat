@echo off
chcp 65001 >nul
REM Практическая работа: Диагностика клиентского компьютера
REM Автор: Александр Орлов
REM Дата: 01.12.2026

set "REPORT=%~dp0pc_report.txt"

echo ============================================================
echo Диагностика компьютера
echo ============================================================
echo.
echo Сбор данных, подождите...

>"%REPORT%" echo ============================================================
>>"%REPORT%" echo Диагностика компьютера
>>"%REPORT%" echo ============================================================
>>"%REPORT%" echo.

REM ---------- Операционная система ----------
echo.
echo --- Операционная система ---
echo --- Операционная система --->>"%REPORT%"
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Version"') do (
    echo Версия: %%A
    echo Версия: %%A>>"%REPORT%"
)

REM ---------- Процессор ----------
echo.
echo --- Процессор ---
echo --- Процессор --->>"%REPORT%"
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_Processor).Name"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)

REM ---------- Оперативная память ----------
echo.
echo --- Память ---
echo --- Память --->>"%REPORT%"
for /f "tokens=1,2" %%A in ('powershell -NoProfile -Command "$os = Get-CimInstance Win32_OperatingSystem; $t = [math]::Round($os.TotalVisibleMemorySize / 1048576); $f = [math]::Round($os.FreePhysicalMemory / 1048576); Write-Output \"$t $f\""') do (
    echo Всего памяти: %%A ГБ
    echo Всего памяти: %%A ГБ>>"%REPORT%"
    echo Свободно памяти: %%B ГБ
    echo Свободно памяти: %%B ГБ>>"%REPORT%"
)

REM ---------- Диск C ----------
echo.
echo --- Диск C ---
echo --- Диск C --->>"%REPORT%"
for /f "tokens=1,2" %%A in ('powershell -NoProfile -Command "$d = Get-CimInstance Win32_LogicalDisk -Filter \"DeviceID='C:'\"; $t = [math]::Round($d.Size / 1073741824); $f = [math]::Round($d.FreeSpace / 1073741824); Write-Output \"$t $f\""') do (
    echo Всего на диске: %%A ГБ
    echo Всего на диске: %%A ГБ>>"%REPORT%"
    echo Свободно на диске: %%B ГБ
    echo Свободно на диске: %%B ГБ>>"%REPORT%"
)

REM ---------- Установленные программы ----------
echo.
echo --- Установленные программы ---
echo --- Установленные программы --->>"%REPORT%"
echo Идет поиск программ...
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*, HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* | Where-Object {$_.DisplayName} | Select-Object -ExpandProperty DisplayName | Sort-Object -Unique"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)

echo.
echo ============================================================
echo Отчёт сохранён в pc_report.txt
echo ============================================================
>>"%REPORT%" echo.
>>"%REPORT%" echo ============================================================
>>"%REPORT%" echo Отчёт сохранён
>>"%REPORT%" echo ============================================================

pause
