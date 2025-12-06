@echo off
REM LunaWeather Local Development Startup Script (Windows)
REM Starts both backend and frontend for local development

echo.
echo 🌙 LunaWeather Local Development
echo ==================================
echo.

REM Check if .env file exists
if not exist ".env" (
    echo ⚠️  Warning: .env file not found
    echo Creating .env from .env.example...
    if exist ".env.example" (
        copy ".env.example" ".env" >nul
        echo ✅ Created .env file. Please configure if needed.
    ) else (
        echo ❌ Error: .env.example not found
        exit /b 1
    )
)

echo 📦 Starting Backend Server...
echo.

REM Start backend in background
start "LunaWeather Backend" cmd /c "run-backend.sh"

REM Wait for backend to start
echo ⏳ Waiting for backend to start...
timeout /t 15 /nobreak >nul

echo.
echo 🎨 Starting Frontend Server...
echo.
echo Press Ctrl+C to stop all servers
echo ==================================
echo.

REM Start frontend (this will keep the window open)
npm run dev
