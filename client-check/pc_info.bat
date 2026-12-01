@echo off
chcp 65001 >nul
REM Практическая работа: Диагностика клиентского компьютера
REM Автор: Александр Орлов
REM Дата: 01.12.2026

set "REPORT=%~dp0pc_report.txt"
> "%REPORT%" echo ============================================================
>>"%REPORT%" echo Диагностика компьютера
>>"%REPORT%" echo ============================================================

echo ============================================================
echo Диагностика компьютера
echo ============================================================
echo.

REM ---------- Операционная система ----------
echo Операционная система:
echo Операционная система:>>"%REPORT%"
for /f "tokens=1,* delims==" %%A in ('wmic os get Caption /value ^| findstr "="') do (
    echo %%B
    echo %%B>>"%REPORT%"
)
for /f "tokens=1,* delims==" %%A in ('wmic os get Version /value ^| findstr "="') do (
    echo Версия: %%B
    echo Версия: %%B>>"%REPORT%"
)
echo.

REM ---------- Процессор ----------
echo Процессор:
echo Процессор:>>"%REPORT%"
for /f "skip=1 tokens=* delims=" %%A in ('wmic cpu get Name ^| findstr /R /V "^$"') do (
    echo %%A
    echo %%A>>"%REPORT%"
)
echo.

REM ---------- Оперативная память ----------
echo Память:
echo Память:>>"%REPORT%"
for /f "skip=1 tokens=1,2" %%A in ('wmic OS get TotalVisibleMemorySize^,FreePhysicalMemory ^| findstr /R /V "^$"') do (
    set /a TOTAL_MB=%%A/1048576
    set /a FREE_MB=%%B/1048576
)
echo Всего памяти: %TOTAL_MB% ГБ
echo Всего памяти: %TOTAL_MB% ГБ>>"%REPORT%"
echo Свободно памяти: %FREE_MB% ГБ
echo Свободно памяти: %FREE_MB% ГБ>>"%REPORT%"
echo.

REM ---------- Диск C ----------
echo Диск C:
echo Диск C:>>"%REPORT%"
for /f "skip=1 tokens=1,2" %%A in ('wmic logicaldisk where "DeviceID='C:'" get Size^,FreeSpace ^| findstr /R /V "^$"') do (
    set /a TOTAL_DISK=%%A/1073741824
    set /a FREE_DISK=%%B/1073741824
)
echo Всего на диске C: %TOTAL_DISK% ГБ
echo Всего на диске C: %TOTAL_DISK% ГБ>>"%REPORT%"
echo Свободно на диске C: %FREE_DISK% ГБ
echo Свободно на диске C: %FREE_DISK% ГБ>>"%REPORT%"
echo.

REM ---------- Установленные программы ----------
echo Идёт поиск программ...
echo Идёт поиск программ...>>"%REPORT%"
echo Установленные программы:
echo Установленные программы:>>"%REPORT%"
for /f "tokens=2,*" %%A in ('reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall" /s /v DisplayName 2^>nul ^| findstr /I "DisplayName"') do (
    echo %%B
    echo %%B>>"%REPORT%"
)
for /f "tokens=2,*" %%A in ('reg query "HKLM\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall" /s /v DisplayName 2^>nul ^| findstr /I "DisplayName"') do (
    echo %%B
    echo %%B>>"%REPORT%"
)

echo.
echo ============================================================
echo Отчёт сохранён!
echo Файл: %REPORT%
echo Отчёт сохранён!>>"%REPORT%"
pause
