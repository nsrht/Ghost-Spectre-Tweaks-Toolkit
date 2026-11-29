
@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul

title Ghost Spectre Tweaks Toolkit v1.0.0
color 0B
mode con cols=100 lines=40 >nul 2>&1

:: ============================================================
:: Ghost Spectre Tweaks Toolkit
:: Version: 1.0.0
:: Platform: Windows 11 x64
:: License: MIT
:: ============================================================

set "VERSION=1.0.0"
set "ROOT=%~dp0"
set "BACKUP=%ROOT%backups"
set "REPORT=%ROOT%reports"
set "UNDO=%BACKUP%\restore-tweaks.bat"

:: Administrator check
fltmc >nul 2>&1
if errorlevel 1 (
    echo Requesting administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

if not exist "%BACKUP%" mkdir "%BACKUP%"
if not exist "%REPORT%" mkdir "%REPORT%"

:: Create rollback script
if not exist "%UNDO%" (
    >"%UNDO%" echo @echo off
    >>"%UNDO%" echo fltmc ^>nul 2^>^&1
    >>"%UNDO%" echo if errorlevel 1 exit /b 1
)

goto MENU

:MENU
cls
echo.
echo ======================================================================
echo              GHOST SPECTRE TWEAKS TOOLKIT v%VERSION%
echo ======================================================================
echo.
echo  WINDOWS TWEAKS
echo.
echo   [01] Disable Xbox Game Bar and Game DVR
echo   [02] Disable Windows mouse acceleration
echo   [03] Reduce Windows menu delay
echo   [04] Disable startup application delay
echo   [05] Restore classic right-click context menu
echo   [06] Disable Bing results in Windows Search
echo   [07] Disable suggested and promoted applications
echo   [08] Disable automatic folder type discovery
echo   [09] Disable Windows Update driver delivery
echo   [10] Disable Edge background processes
echo   [11] Disable Windows transparency effects
echo   [12] Disable Windows hibernation and Fast Startup
echo.
echo  SYSTEM TOOLS
echo.
echo   [13] Check SSD TRIM status
echo   [14] Generate system diagnostic report
echo   [15] Check Windows system integrity
echo   [16] Clean current user temporary files
echo   [17] Check missing application protocols
echo   [18] Open Windows management tools
echo.
echo  BACKUP AND MAINTENANCE
echo.
echo   [19] Create Windows restore point
echo   [20] Apply recommended tweaks
echo   [21] Restore original registry values
echo   [22] Enable Windows hibernation
echo   [23] Restart Windows Explorer
echo   [24] Restart computer
echo.
echo   [00] Exit
echo.
echo ======================================================================

set "OPTION="
set /p "OPTION=Select an option: "

if "%OPTION%"=="01" goto GAMEBAR
if "%OPTION%"=="02" goto MOUSE
if "%OPTION%"=="03" goto MENUDELAY
if "%OPTION%"=="04" goto STARTUP
if "%OPTION%"=="05" goto CONTEXT
if "%OPTION%"=="06" goto BING
if "%OPTION%"=="07" goto SUGGESTIONS
if "%OPTION%"=="08" goto FOLDERS
if "%OPTION%"=="09" goto DRIVERS
if "%OPTION%"=="10" goto EDGE
if "%OPTION%"=="11" goto TRANSPARENCY
if "%OPTION%"=="12" goto HIBERNATION
if "%OPTION%"=="13" goto TRIM
if "%OPTION%"=="14" goto DIAGNOSTICS
if "%OPTION%"=="15" goto INTEGRITY
if "%OPTION%"=="16" goto CLEANUP
if "%OPTION%"=="17" goto PROTOCOLS
if "%OPTION%"=="18" goto TOOLS
if "%OPTION%"=="19" goto RESTOREPOINT
if "%OPTION%"=="20" goto RECOMMENDED
if "%OPTION%"=="21" goto RESTORE
if "%OPTION%"=="22" goto ENABLEHIBERNATION
if "%OPTION%"=="23" goto RESTARTEXPLORER
if "%OPTION%"=="24" goto REBOOT
if "%OPTION%"=="00" goto EXIT
if "%OPTION%"=="0" goto EXIT

goto MENU

:: ============================================================
:: REGISTRY HELPER
:: Saves original values before applying changes.
:: Supports DWORD and SZ values used by this toolkit.
:: ============================================================

:SETREG
set "KEY=%~1"
set "VALUE=%~2"
set "TYPE=%~3"
set "DATA=%~4"
set "OLDTYPE="
set "OLDDATA="
set "SAVED="
set "MARKER=%KEY%::%VALUE%"

findstr /L /X /C:"REM %MARKER%" "%UNDO%" >nul 2>&1
if not errorlevel 1 set "SAVED=1"

if not defined SAVED (
    reg query "%KEY%" /v "%VALUE%" >nul 2>&1
    if errorlevel 1 (
        >>"%UNDO%" echo reg delete "%KEY%" /v "%VALUE%" /f
    ) else (
        for /f "skip=2 tokens=1,2,*" %%A in ('reg query "%KEY%" /v "%VALUE%" 2^>nul') do (
            if /I "%%A"=="%VALUE%" (
                set "OLDTYPE=%%B"
                set "OLDDATA=%%C"
            )
        )
        call :SAVEOLD
        if errorlevel 1 exit /b 1
    )
    >>"%UNDO%" echo REM %MARKER%
)

reg add "%KEY%" /v "%VALUE%" /t "%TYPE%" /d "%DATA%" /f >nul 2>&1

if errorlevel 1 (
    echo [ERROR] %VALUE%
    exit /b 1
)

echo [OK] %VALUE% = %DATA%
exit /b 0

:SAVEOLD
if /I not "%OLDTYPE%"=="REG_DWORD" if /I not "%OLDTYPE%"=="REG_SZ" (
    echo [SKIPPED] Unsupported original value type: %VALUE%
    exit /b 1
)
>>"%UNDO%" echo reg add "%KEY%" /v "%VALUE%" /t "%OLDTYPE%" /d "%OLDDATA%" /f
exit /b 0

:: ============================================================
:: 01 - XBOX GAME BAR
:: ============================================================

:GAMEBAR
cls
echo Disabling Xbox Game Bar and Game DVR...
echo.
call :APPLY_GAMEBAR
goto DONE

:APPLY_GAMEBAR
call :SETREG "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" "AppCaptureEnabled" "REG_DWORD" "0"
call :SETREG "HKCU\System\GameConfigStore" "GameDVR_Enabled" "REG_DWORD" "0"
call :SETREG "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" "AllowGameDVR" "REG_DWORD" "0"
call :SETREG "HKCU\SOFTWARE\Microsoft\GameBar" "UseNexusForGameBarEnabled" "REG_DWORD" "0"

echo.
echo Game capture settings have been processed.
echo This may reduce missing ms-gamingoverlay prompts.
echo Third-party applications can still call missing protocols.
exit /b

:: ============================================================
:: 02 - MOUSE ACCELERATION
:: ============================================================

:MOUSE
cls
echo Disabling Windows mouse acceleration...
call :APPLY_MOUSE
goto DONE

:APPLY_MOUSE
call :SETREG "HKCU\Control Panel\Mouse" "MouseSpeed" "REG_SZ" "0"
call :SETREG "HKCU\Control Panel\Mouse" "MouseThreshold1" "REG_SZ" "0"
call :SETREG "HKCU\Control Panel\Mouse" "MouseThreshold2" "REG_SZ" "0"

echo Sign out or restart Windows to apply changes.
exit /b

:: ============================================================
:: 03 - MENU DELAY
:: ============================================================

:MENUDELAY
cls
echo Reducing Windows menu delay...
call :APPLY_MENUDELAY
goto DONE

:APPLY_MENUDELAY
call :SETREG "HKCU\Control Panel\Desktop" "MenuShowDelay" "REG_SZ" "100"
exit /b

:: ============================================================
:: 04 - STARTUP DELAY
:: ============================================================

:STARTUP
cls
echo Disabling startup application delay...
call :APPLY_STARTUP
goto DONE

:APPLY_STARTUP
call :SETREG "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" "StartupDelayInMSec" "REG_DWORD" "0"
exit /b

:: ============================================================
:: 05 - CLASSIC CONTEXT MENU
:: ============================================================

:CONTEXT
cls
echo Restoring classic Windows context menu...
echo.

set "CONTEXTKEY=HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}"

reg query "%CONTEXTKEY%" >nul 2>&1
if not errorlevel 1 (
    echo Context menu key already exists.
    echo Skipping to preserve the existing configuration.
    goto DONE
)

>>"%UNDO%" echo reg delete "%CONTEXTKEY%" /f

reg add "%CONTEXTKEY%\InprocServer32" /ve /t REG_SZ /d "" /f

echo.
echo Restart Explorer or sign out to apply changes.
echo Compatibility depends on the Windows build.
goto DONE

:: ============================================================
:: 06 - WINDOWS SEARCH
:: ============================================================

:BING
cls
echo Disabling web suggestions in Windows Search...
call :APPLY_BING
goto DONE

:APPLY_BING
call :SETREG "HKCU\Software\Policies\Microsoft\Windows\Explorer" "DisableSearchBoxSuggestions" "REG_DWORD" "1"
exit /b

:: ============================================================
:: 07 - SUGGESTED APPLICATIONS
:: ============================================================

:SUGGESTIONS
cls
echo Disabling suggested Windows applications...
call :APPLY_SUGGESTIONS
goto DONE

:APPLY_SUGGESTIONS
set "CDM=HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"

call :SETREG "%CDM%" "SilentInstalledAppsEnabled" "REG_DWORD" "0"
call :SETREG "%CDM%" "SystemPaneSuggestionsEnabled" "REG_DWORD" "0"
call :SETREG "%CDM%" "SoftLandingEnabled" "REG_DWORD" "0"
call :SETREG "%CDM%" "SubscribedContent-338388Enabled" "REG_DWORD" "0"
call :SETREG "%CDM%" "SubscribedContent-338389Enabled" "REG_DWORD" "0"
call :SETREG "%CDM%" "SubscribedContent-353694Enabled" "REG_DWORD" "0"
call :SETREG "%CDM%" "SubscribedContent-353696Enabled" "REG_DWORD" "0"
exit /b

:: ============================================================
:: 08 - FOLDER TYPE DISCOVERY
:: ============================================================

:FOLDERS
cls
echo Disabling automatic folder type discovery...
call :APPLY_FOLDERS
goto DONE

:APPLY_FOLDERS
call :SETREG "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell" "FolderType" "REG_SZ" "NotSpecified"

echo Existing cached folder views may remain unchanged.
exit /b

:: ============================================================
:: 09 - WINDOWS UPDATE DRIVERS
:: ============================================================

:DRIVERS
cls
echo Disabling driver delivery through Windows Update...
echo.
echo This does not disable ordinary Windows security updates.
echo You will be responsible for maintaining your drivers.
echo.
choice /C YN /M "Continue"
if errorlevel 2 goto MENU

call :SETREG "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" "ExcludeWUDriversInQualityUpdate" "REG_DWORD" "1"
goto DONE

:: ============================================================
:: 10 - MICROSOFT EDGE
:: ============================================================

:EDGE
cls
echo Disabling Edge background activity...
call :APPLY_EDGE
goto DONE

:APPLY_EDGE
call :SETREG "HKLM\SOFTWARE\Policies\Microsoft\Edge" "StartupBoostEnabled" "REG_DWORD" "0"
call :SETREG "HKLM\SOFTWARE\Policies\Microsoft\Edge" "BackgroundModeEnabled" "REG_DWORD" "0"

echo Edge and WebView2 will not be uninstalled.
exit /b

:: ============================================================
:: 11 - TRANSPARENCY
:: ============================================================

:TRANSPARENCY
cls
echo Disabling Windows transparency effects...
call :SETREG "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" "EnableTransparency" "REG_DWORD" "0"
goto DONE

:: ============================================================
:: 12 - HIBERNATION
:: ============================================================

:HIBERNATION
cls
echo Disabling Windows hibernation...
echo.
echo WARNING:
echo This also disables Fast Startup and hybrid sleep support.
echo.
choice /C YN /M "Continue"
if errorlevel 2 goto MENU

powercfg -h off

if errorlevel 1 (
    echo [ERROR] Hibernation could not be disabled.
) else (
    echo [OK] Hibernation disabled.
)
goto DONE

:: ============================================================
:: 13 - SSD TRIM
:: ============================================================

:TRIM
cls
echo Checking SSD TRIM status...
echo.

fsutil behavior query DisableDeleteNotify

echo.
echo DisableDeleteNotify = 0 : TRIM notifications enabled
echo DisableDeleteNotify = 1 : TRIM notifications disabled
echo.
echo No storage settings have been changed.
goto DONE

:: ============================================================
:: 14 - SYSTEM DIAGNOSTICS
:: ============================================================

:DIAGNOSTICS
cls
echo Generating diagnostic report...
echo.
set "OUT=%REPORT%\SystemReport.txt"

>"%OUT%" echo Ghost Spectre Tweaks Toolkit - System Report
>>"%OUT%" echo Generated: %DATE% %TIME%
>>"%OUT%" echo ===============================================

echo [1/14] Windows and hardware information...
>>"%OUT%" echo.
>>"%OUT%" echo ===== SYSTEM INFORMATION =====
systeminfo >>"%OUT%" 2>&1

echo [2/14] Running processes...
>>"%OUT%" echo.
>>"%OUT%" echo ===== RUNNING PROCESSES =====
tasklist /fo table >>"%OUT%" 2>&1

echo [3/14] Running services...
>>"%OUT%" echo.
>>"%OUT%" echo ===== RUNNING SERVICES =====
sc query type= service state= active >>"%OUT%" 2>&1

echo [4/14] Installed drivers...
>>"%OUT%" echo.
>>"%OUT%" echo ===== INSTALLED DRIVERS =====
pnputil /enum-drivers >>"%OUT%" 2>&1

echo [5/14] Startup applications...
>>"%OUT%" echo.
>>"%OUT%" echo ===== STARTUP APPLICATIONS =====
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" >>"%OUT%" 2>&1
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" >>"%OUT%" 2>&1
reg query "HKLM\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run" >>"%OUT%" 2>&1

dir "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup" >>"%OUT%" 2>&1
dir "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Startup" >>"%OUT%" 2>&1

echo [6/14] Scheduled tasks...
>>"%OUT%" echo.
>>"%OUT%" echo ===== SCHEDULED TASKS =====
schtasks /query /fo LIST >>"%OUT%" 2>&1

echo [7/14] Network connections...
>>"%OUT%" echo.
>>"%OUT%" echo ===== NETWORK CONNECTIONS =====
netstat -ano >>"%OUT%" 2>&1

echo [8/14] Power configuration...
>>"%OUT%" echo.
>>"%OUT%" echo ===== POWER CONFIGURATION =====
powercfg /getactivescheme >>"%OUT%" 2>&1
powercfg /a >>"%OUT%" 2>&1

echo [9/14] Storage information...
>>"%OUT%" echo.
>>"%OUT%" echo ===== STORAGE INFORMATION =====
fsutil behavior query DisableDeleteNotify >>"%OUT%" 2>&1
powershell -NoProfile -Command "Get-PhysicalDisk | Format-Table FriendlyName,MediaType,HealthStatus,OperationalStatus,Size -AutoSize" >>"%OUT%" 2>&1

echo [10/14] System errors...
>>"%OUT%" echo.
>>"%OUT%" echo ===== RECENT SYSTEM ERRORS =====
wevtutil qe System /q:"*[System[(Level=1 or Level=2)]]" /c:30 /rd:true /f:text >>"%OUT%" 2>&1

echo [11/14] Application errors...
>>"%OUT%" echo.
>>"%OUT%" echo ===== RECENT APPLICATION ERRORS =====
wevtutil qe Application /q:"*[System[(Level=1 or Level=2)]]" /c:30 /rd:true /f:text >>"%OUT%" 2>&1

echo [12/14] Windows optional features...
>>"%OUT%" echo.
>>"%OUT%" echo ===== OPTIONAL FEATURES =====
dism /Online /Get-Features /Format:Table >>"%OUT%" 2>&1

echo [13/14] Installed Windows applications...
>>"%OUT%" echo.
>>"%OUT%" echo ===== APPX PACKAGES =====
powershell -NoProfile -Command "Get-AppxPackage | Select-Object Name,Version | Format-Table -AutoSize" >>"%OUT%" 2>&1

echo [14/14] Application protocols...
>>"%OUT%" echo.
>>"%OUT%" echo ===== APPLICATION PROTOCOLS =====
reg query "HKCR\ms-gamingoverlay" /s >>"%OUT%" 2>&1
reg query "HKCR\ms-gamebar" /s >>"%OUT%" 2>&1
reg query "HKCR\microsoft-edge" /s >>"%OUT%" 2>&1

echo.
echo Report saved to:
echo "%OUT%"
echo.
echo WARNING: Reports may contain personal system information.
echo Review the report before sharing it publicly.

start "" notepad.exe "%OUT%"
goto DONE

:: ============================================================
:: 15 - WINDOWS INTEGRITY
:: Read-only verification, no automatic repairs.
:: ============================================================

:INTEGRITY
cls
echo Checking Windows system integrity...
echo.
echo Ghost Spectre intentionally modifies Windows components.
echo Some warnings may be expected on modified installations.
echo.

DISM /Online /Cleanup-Image /CheckHealth
DISM /Online /Cleanup-Image /ScanHealth
sfc /verifyonly

echo.
echo No automatic Windows repairs were requested.
goto DONE

:: ============================================================
:: 16 - TEMPORARY FILE CLEANUP
:: ============================================================

:CLEANUP
cls
echo Clean current user temporary files.
echo.
echo Target: %TEMP%
echo Only files in the TEMP root older than 7 days are targeted.
echo Close running applications before continuing.
echo.

choice /C YN /M "Continue"
if errorlevel 2 goto MENU

powershell -NoProfile -Command "$p=[IO.Path]::GetFullPath($env:TEMP); if ($p -eq [IO.Path]::GetPathRoot($p)) {throw 'Unsafe TEMP path'}; Get-ChildItem -LiteralPath $p -File -Force -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-7) } | Remove-Item -Force -ErrorAction Continue"

echo.
echo Cleanup attempt completed.
echo Files in use may have been skipped.
goto DONE

:: ============================================================
:: 17 - APPLICATION PROTOCOL DIAGNOSTICS
:: ============================================================

:PROTOCOLS
cls
echo Checking Windows application protocols...
echo.

for %%P in (ms-gamingoverlay ms-gamebar ms-gamebarservices microsoft-edge) do (
    reg query "HKCR\%%P" >nul 2>&1
    if errorlevel 1 (
        echo [MISSING] %%P
    ) else (
        echo [REGISTERED] %%P
    )
)

echo.
echo Checking Microsoft Edge...

if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
    echo [FOUND] Microsoft Edge
) else (
    if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (
        echo [FOUND] Microsoft Edge
    ) else (
        echo [NOT FOUND] Edge in standard installation paths
    )
)

echo.
echo Checking Microsoft Edge WebView2 Runtime...

if exist "%ProgramFiles(x86)%\Microsoft\EdgeWebView\Application\" (
    echo [FOUND] WebView2 installation directory
) else (
    echo [NOT FOUND] WebView2 in standard installation path
)

echo.
echo A registered protocol does not guarantee a working handler.
echo No protocols or application files have been modified.
echo.
echo Edge download:
echo https://www.microsoft.com/edge/download
echo.
echo WebView2 Runtime:
echo https://developer.microsoft.com/microsoft-edge/webview2/
goto DONE

:: ============================================================
:: 18 - WINDOWS MANAGEMENT TOOLS
:: ============================================================

:TOOLS
cls
echo.
echo ============================================================
echo                   WINDOWS MANAGEMENT TOOLS
echo ============================================================
echo.
echo  [1] Reliability Monitor
echo  [2] Resource Monitor
echo  [3] Event Viewer
echo  [4] Services
echo  [5] Device Manager
echo  [6] Task Scheduler
echo  [7] Advanced System Properties
echo  [8] Windows Optional Features
echo  [9] Installed Applications
echo  [A] Disk Management
echo  [B] Startup Folder
echo  [C] Performance Options
echo  [0] Return
echo.

choice /C 123456789ABC0 /N /M "Select: "

if errorlevel 13 goto MENU
if errorlevel 12 goto TOOL_PERFORMANCE
if errorlevel 11 goto TOOL_STARTUP
if errorlevel 10 goto TOOL_DISK
if errorlevel 9 goto TOOL_APPS
if errorlevel 8 goto TOOL_FEATURES
if errorlevel 7 goto TOOL_ADVANCED
if errorlevel 6 goto TOOL_TASKS
if errorlevel 5 goto TOOL_DEVICES
if errorlevel 4 goto TOOL_SERVICES
if errorlevel 3 goto TOOL_EVENTS
if errorlevel 2 goto TOOL_RESOURCE
if errorlevel 1 goto TOOL_RELIABILITY
goto TOOLS

:TOOL_RELIABILITY
start "" perfmon.exe /rel
goto TOOLS

:TOOL_RESOURCE
start "" resmon.exe
goto TOOLS

:TOOL_EVENTS
start "" eventvwr.msc
goto TOOLS

:TOOL_SERVICES
start "" services.msc
goto TOOLS

:TOOL_DEVICES
start "" devmgmt.msc
goto TOOLS

:TOOL_TASKS
start "" taskschd.msc
goto TOOLS

:TOOL_ADVANCED
start "" SystemPropertiesAdvanced.exe
goto TOOLS

:TOOL_FEATURES
start "" optionalfeatures.exe
goto TOOLS

:TOOL_APPS
start "" explorer.exe shell:AppsFolder
goto TOOLS

:TOOL_DISK
start "" diskmgmt.msc
goto TOOLS

:TOOL_STARTUP
start "" explorer.exe shell:startup
goto TOOLS

:TOOL_PERFORMANCE
start "" SystemPropertiesPerformance.exe
goto TOOLS

:: ============================================================
:: 19 - SYSTEM RESTORE POINT
:: ============================================================

:RESTOREPOINT
cls
echo Creating Windows restore point...
echo.
echo System Protection must already be available and enabled.
echo.

powershell -NoProfile -Command "try { Checkpoint-Computer -Description 'Before Ghost Spectre Tweaks' -RestorePointType MODIFY_SETTINGS -ErrorAction Stop; Write-Host 'Restore point command completed.' } catch { Write-Host $_.Exception.Message; exit 1 }"

if errorlevel 1 (
    echo [WARNING] Restore point creation failed.
    echo System Protection may be disabled or unavailable.
)
goto DONE

:: ============================================================
:: 20 - RECOMMENDED TWEAKS
:: ============================================================

:RECOMMENDED
cls
echo Recommended configuration:
echo.
echo - Disable Windows mouse acceleration
echo - Reduce menu opening delay
echo - Disable web search suggestions
echo - Disable suggested applications
echo - Disable Edge background activity
echo.
echo Game capture, drivers, hibernation and folder views
echo will not be changed by this preset.
echo.
choice /C YN /M "Apply recommended configuration"
if errorlevel 2 goto MENU

call :APPLY_MOUSE
call :APPLY_MENUDELAY
call :APPLY_BING
call :APPLY_SUGGESTIONS
call :APPLY_EDGE

echo.
echo Recommended configuration processed.
goto DONE

:: ============================================================
:: 21 - REGISTRY RESTORE
:: ============================================================

:RESTORE
cls
echo Restore original registry values.
echo.
echo This operation restores values recorded by this toolkit.
echo It does not restore deleted files or hibernation settings.
echo.

if not exist "%UNDO%" (
    echo No rollback script found.
    goto DONE
)

choice /C YN /M "Restore original registry values"
if errorlevel 2 goto MENU

call "%UNDO%"

echo.
echo Rollback commands completed.
echo Review the output for any failed commands.
echo Restart Windows before applying new tweaks.
echo.
choice /C YN /M "Archive the rollback script"
if errorlevel 2 goto DONE

if exist "%BACKUP%\restore-tweaks.previous.bat" (
    echo Archive already exists. Keeping current rollback file.
    goto DONE
)

move "%UNDO%" "%BACKUP%\restore-tweaks.previous.bat"

if not exist "%UNDO%" (
    >"%UNDO%" echo @echo off
    >>"%UNDO%" echo fltmc ^>nul 2^>^&1
    >>"%UNDO%" echo if errorlevel 1 exit /b 1
)
goto DONE

:: ============================================================
:: 22 - ENABLE HIBERNATION
:: ============================================================

:ENABLEHIBERNATION
cls
echo Enabling Windows hibernation...
powercfg -h on

if errorlevel 1 (
    echo [ERROR] Hibernation could not be enabled.
) else (
    echo [OK] Hibernation enabled.
)
goto DONE

:: ============================================================
:: 23 - RESTART EXPLORER
:: ============================================================

:RESTARTEXPLORER
cls
echo Restarting Windows Explorer closes open Explorer windows.
choice /C YN /M "Continue"
if errorlevel 2 goto MENU

taskkill /f /im explorer.exe >nul 2>&1
start "" explorer.exe
goto DONE

:: ============================================================
:: 24 - RESTART COMPUTER
:: ============================================================

:REBOOT
cls
echo Save your open files before restarting.
choice /C YN /M "Restart computer"
if errorlevel 2 goto MENU

shutdown /r /t 15 /c "Ghost Spectre Tweaks Toolkit"
echo.
echo Restart scheduled in 15 seconds.
echo Run shutdown /a to cancel.
goto DONE

:DONE
echo.
echo ======================================================================
pause
goto MENU

:EXIT
endlocal
exit /b 0
