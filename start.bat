@echo off
cd /d "%~dp0"
where py >nul 2>nul || (echo Install Python 3.11 or newer from python.org, then run this again. & pause & exit /b 1)
where npm >nul 2>nul || (echo Install Node.js LTS from nodejs.org, then run this again. & pause & exit /b 1)
if not exist .venv\Scripts\python.exe py -m venv .venv || goto fail
.venv\Scripts\python.exe -m pip install -q -r requirements.txt || goto fail
cd frontend
call npm install || goto fail
cd ..
start "ReLoop backend" cmd /k .venv\Scripts\python.exe -m uvicorn backend.main:app --reload
start "ReLoop frontend" /d "%~dp0frontend" cmd /k npm run dev -- --port 5173 --strictPort --open
exit /b 0
:fail
echo Setup failed. Copy the error shown above.
pause
