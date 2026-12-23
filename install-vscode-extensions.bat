@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title VS Code All Extensions Installer (18 Extensions)

echo ========================================================
echo   VS Code All Extensions One-Click Installer
echo   Total Extensions: 18
echo ========================================================
echo.

:: Locate Microsoft VS Code CLI (prioritize official VS Code over Cursor)
set "CODE_CMD="
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" (
    set "CODE_CMD=%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd"
) else if exist "%ProgramFiles%\Microsoft VS Code\bin\code.cmd" (
    set "CODE_CMD=%ProgramFiles%\Microsoft VS Code\bin\code.cmd"
) else if exist "%ProgramFiles(x86)%\Microsoft VS Code\bin\code.cmd" (
    set "CODE_CMD=%ProgramFiles(x86)%\Microsoft VS Code\bin\code.cmd"
) else (
    where code.cmd >nul 2>nul
    if !errorlevel! equ 0 (
        set "CODE_CMD=code.cmd"
    )
)

if "%CODE_CMD%"=="" (
    echo [ERROR] Microsoft VS Code command line tool not found!
    echo Please make sure VS Code is installed on this computer.
    pause
    exit /b 1
)

echo Using VS Code CLI: "%CODE_CMD%"
echo.

set "TOTAL=18"
set "OK=0"
set "FAIL=0"
set "COUNT=0"

for %%E in (
    anthropic.claude-code
    bradlc.vscode-tailwindcss
    christian-kohler.npm-intellisense
    christian-kohler.path-intellisense
    dbaeumer.vscode-eslint
    esbenp.prettier-vscode
    formulahendry.auto-close-tag
    formulahendry.auto-rename-tag
    jeffersonlicet.snipped
    nucllear.vscode-extension-auto-import
    planbcoding.vscode-react-refactor
    postman.postman-for-vscode
    rangav.vscode-thunder-client
    ritwickdey.liveserver
    saoudrizwan.claude-dev
    stylelint.vscode-stylelint
    vscode-icons-team.vscode-icons
    xabikos.reactsnippets
) do (
    set /a COUNT+=1
    echo [!COUNT!/%TOTAL%] Installing %%E ...
    call "%CODE_CMD%" --install-extension %%E --force >nul 2>&1
    if !errorlevel! equ 0 (
        echo        [OK] %%E
        set /a OK+=1
    ) else (
        echo        [FAILED] %%E
        set /a FAIL+=1
    )
)

echo.
echo Applying VS Code icon theme and folder settings...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$p = Join-Path $env:APPDATA 'Code\User\settings.json';" ^
    "$dir = Split-Path $p -Parent;" ^
    "if (!(Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null };" ^
    "if (Test-Path $p) { try { $j = Get-Content $p -Raw | ConvertFrom-Json } catch { $j = [pscustomobject]@{} } } else { $j = [pscustomobject]@{} };" ^
    "if ($null -eq $j) { $j = [pscustomobject]@{} };" ^
    "$j | Add-Member -NotePropertyName 'workbench.iconTheme' -NotePropertyValue 'vscode-icons' -Force;" ^
    "$j | Add-Member -NotePropertyName 'explorer.compactFolders' -NotePropertyValue $false -Force;" ^
    "$j | ConvertTo-Json -Depth 10 | Set-Content -Path $p -Encoding UTF8"

if %errorlevel% equ 0 (
    echo        [OK] Settings updated: vscode-icons and compactFolders off
) else (
    echo        [SKIP] Could not update settings.json automatically
)

echo.
echo ========================================================
echo   Finished! Installed: !OK!/%TOTAL%  ^|  Failed: !FAIL!
echo   Please reload/restart VS Code if icons do not update.
echo ========================================================
echo.
pause
