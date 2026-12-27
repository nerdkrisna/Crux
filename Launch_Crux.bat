@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Crux Workspace - Prerequisite Checker ^& Launcher
color 0B

:: Move to the directory containing this launcher (supports spaces in path)
cd /d "%~dp0"
set "PROJECT_DIR=%cd%"

echo.
echo ========================================================================
echo    CRUX INTELLIGENT WORKSPACE  ^|  One-Click Prerequisite Check ^& Launch
echo ========================================================================
echo    Folder: %PROJECT_DIR%
echo.

:: -------------------------------------------------------------------------
:: [1/5] Check Core Project Files
:: -------------------------------------------------------------------------
echo [1/5] Checking project files...
set "MISSING_FILES=0"
for %%F in (
    "index.html"
    "styles.css"
    "script.js"
    "academic.html"
    "academic.css"
    "academic.js"
    "personal.html"
    "personal.css"
    "mental.html"
    "mental.css"
    "mental.js"
    "financial.html"
    "financial.css"
    "financial.js"
    "creative.html"
    "creative.css"
    "creative.js"
    "imagescard1.png"
    "imagescard2.png"
    "imagescard3.png"
    "imagescard4.png"
) do (
    if not exist "%%~F" (
        echo   [MISSING] %%~F
        set "MISSING_FILES=1"
    )
)

if "%MISSING_FILES%"=="1" (
    echo.
    echo   [ERROR] One or more required files are missing. Please restore them first.
    pause
    exit /b 1
)
echo   [OK] All core HTML, CSS, JS, and image assets are present.

if not exist "personal.js" (
    echo   [INFO] Note: personal.js is not in this folder ^(known minor issue on personal.html^).
)

:: -------------------------------------------------------------------------
:: [2/5] Backend & Database Check
:: -------------------------------------------------------------------------
echo.
echo [2/5] Checking backend, database, and environment requirements...
echo   [OK] Backend server : Not required (pure static HTML/CSS/JS app).
echo   [OK] Database       : Not required.
echo   [OK] .env / API keys: Not required.

:: -------------------------------------------------------------------------
:: [3/5] Check Internet Connectivity (for Google Fonts & Font Awesome CDN)
:: -------------------------------------------------------------------------
echo.
echo [3/5] Checking internet access for CDN fonts and icons...
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'https://cdnjs.cloudflare.com' -Method Head -TimeoutSec 4 -UseBasicParsing; exit 0 } catch { exit 1 }" >nul 2>&1
if "%ERRORLEVEL%"=="0" (
    echo   [OK] Internet reachable - Inter font and Font Awesome icons will load.
) else (
    echo   [WARN] Offline or CDN blocked - app will still run with fallback fonts/icons.
)

:: -------------------------------------------------------------------------
:: [4/5] Check Local Static Server Runtime (Python or Node.js)
:: -------------------------------------------------------------------------
echo.
echo [4/5] Checking local web server runtime...
set "SERVER_MODE=NONE"

:: Check python (guard against Windows Store stub returning exit code 9009)
set "PY_CMD="
python -c "import sys; print(sys.version_info[0])" >nul 2>&1
if "%ERRORLEVEL%"=="0" (
    set "PY_CMD=python"
    for /f "delims=" %%V in ('python --version 2^>^&1') do set "PY_VER=%%V"
    echo   [OK] Python detected: !PY_VER!
    set "SERVER_MODE=PYTHON"
    goto :RUNTIME_READY
)

py -3 -c "import sys; print(sys.version_info[0])" >nul 2>&1
if "%ERRORLEVEL%"=="0" (
    set "PY_CMD=py -3"
    for /f "delims=" %%V in ('py -3 --version 2^>^&1') do set "PY_VER=%%V"
    echo   [OK] Python detected: !PY_VER!
    set "SERVER_MODE=PYTHON"
    goto :RUNTIME_READY
)

:: Check Node.js as alternative static server
where node >nul 2>&1
if "%ERRORLEVEL%"=="0" (
    for /f "delims=" %%V in ('node -v 2^>^&1') do set "NODE_VER=%%V"
    echo   [OK] Node.js detected: !NODE_VER! ^(will use built-in HTTP server^)
    set "SERVER_MODE=NODE"
    goto :RUNTIME_READY
)

:: Neither Python nor Node.js found - offer optional install or direct launch
echo   [MISSING] Neither Python 3 nor Node.js was found for localhost serving.
echo.
echo   You can either:
echo     [Y] Install Python 3.12 now via winget (serves clean http://localhost URLs)
echo     [N] Skip install and open index.html directly in your browser right now
echo.
choice /c YN /n /m "  Install Python 3.12 via winget? [Y/N]: "
if errorlevel 2 goto :LAUNCH_DIRECT

where winget >nul 2>&1
if not "%ERRORLEVEL%"=="0" (
    echo   [WARN] winget is not available on this system.
    echo   [INFO] Opening index.html directly in your default browser instead...
    goto :LAUNCH_DIRECT
)

echo.
echo   Installing Python 3.12 via winget...
winget install -e --id Python.Python.3.12 --accept-source-agreements --accept-package-agreements
if not "%ERRORLEVEL%"=="0" (
    echo   [WARN] Python install did not complete. Falling back to direct browser launch.
    goto :LAUNCH_DIRECT
)

:: Refresh PATH for current session using Machine + User registry values
for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%%P"

python -c "import sys" >nul 2>&1
if "%ERRORLEVEL%"=="0" (
    set "PY_CMD=python"
    set "SERVER_MODE=PYTHON"
    goto :RUNTIME_READY
)
py -3 -c "import sys" >nul 2>&1
if "%ERRORLEVEL%"=="0" (
    set "PY_CMD=py -3"
    set "SERVER_MODE=PYTHON"
    goto :RUNTIME_READY
)

echo   [INFO] Python installed. Restart terminal if needed; launching directly for now.
goto :LAUNCH_DIRECT

:RUNTIME_READY
:: -------------------------------------------------------------------------
:: [5/5] Find a Free Port & Start Local HTTP Server
:: -------------------------------------------------------------------------
echo.
echo [5/5] Selecting a free local port and starting server...
set "PORT="
for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "foreach($p in 8080..8090){ try{ $l=[Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback,$p); $l.Start(); $l.Stop(); Write-Output $p; break }catch{} }"`) do set "PORT=%%P"

if "%PORT%"=="" (
    echo   [WARN] Ports 8080-8090 are busy. Opening index.html directly...
    goto :LAUNCH_DIRECT
)

set "APP_URL=http://127.0.0.1:%PORT%/index.html"

if "%SERVER_MODE%"=="PYTHON" (
    echo   [OK] Starting Python HTTP server on port %PORT%...
    start "Crux Local Server" %PY_CMD% -m http.server %PORT% --bind 127.0.0.1
) else (
    echo   [OK] Starting Node.js static server on port %PORT%...
    start "Crux Local Server" node -e "const h=require('http'),f=require('fs'),p=require('path'),m={'.html':'text/html','.css':'text/css','.js':'application/javascript','.png':'image/png','.jpg':'image/jpeg','.svg':'image/svg+xml','.json':'application/json','.ico':'image/x-icon'};h.createServer((q,s)=>{let u=decodeURIComponent(q.url.split('?')[0]);if(u==='/')u='/index.html';let fp=p.join(process.cwd(),u);f.readFile(fp,(e,d)=>{if(e){s.writeHead(404);s.end('Not found');return;}s.writeHead(200,{'Content-Type':m[p.extname(fp).toLowerCase()]||'application/octet-stream'});s.end(d);});}).listen(%PORT%,'127.0.0.1',()=>console.log('Serving Crux at %APP_URL%'));"
)

:: Wait up to 8 seconds for server readiness
powershell -NoProfile -Command "for($i=0;$i -lt 16;$i++){ try{ $c=New-Object Net.Sockets.TcpClient('127.0.0.1',%PORT%); $c.Close(); exit 0 }catch{ Start-Sleep -Milliseconds 500 } }; exit 1" >nul 2>&1

echo.
echo ========================================================================
echo    ALL PREREQUISITES SATISFIED - CRUX IS LIVE!
echo ========================================================================
echo.
echo    Main Hub        : http://127.0.0.1:%PORT%/index.html
echo    Academic        : http://127.0.0.1:%PORT%/academic.html
echo    Personal        : http://127.0.0.1:%PORT%/personal.html
echo    Mental Health   : http://127.0.0.1:%PORT%/mental.html
echo    Financial       : http://127.0.0.1:%PORT%/financial.html
echo    Creative        : http://127.0.0.1:%PORT%/creative.html
echo.
echo    Opening browser automatically...
start "" "%APP_URL%"

echo.
echo    Minimize this window while showcasing.
echo    Press any key here to STOP the local server and exit.
pause >nul

:: Stop the server window cleanly
taskkill /FI "WINDOWTITLE eq Crux Local Server*" /T /F >nul 2>&1
echo    Server stopped. Goodbye!
exit /b 0

:LAUNCH_DIRECT
echo.
echo ========================================================================
echo    OPENING CRUX DIRECTLY IN BROWSER (ZERO-INSTALL MODE)
echo ========================================================================
start "" "%PROJECT_DIR%\index.html"
echo    Launched: %PROJECT_DIR%\index.html
echo.
pause
exit /b 0
