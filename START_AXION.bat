@echo off
cd /d "%~dp0"
where py >nul 2>nul
if not errorlevel 1 (
start "" "http://127.0.0.1:8000/index.html"
start "" "http://127.0.0.1:8000/admin.html"
py -3 -m http.server 8000 --bind 127.0.0.1
) else (
where python >nul 2>nul
if errorlevel 1 (
echo Python 3 is required. Install it first.
pause
exit /b
)
start "" "http://127.0.0.1:8000/index.html"
start "" "http://127.0.0.1:8000/admin.html"
python -m http.server 8000 --bind 127.0.0.1
)
pause
