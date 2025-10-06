@echo off
echo ===========================================
echo   Next.js Student Management System
echo ===========================================

cd /d "%~dp0nextjs-frontend"

echo.
echo Checking if node_modules exists...

if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    if %ERRORLEVEL% neq 0 (
        echo Failed to install dependencies
        pause
        exit /b 1
    )
) else (
    echo Dependencies already installed
)

echo.
echo Starting Next.js development server...
echo.
echo 🚀 Frontend will be available at: http://localhost:3000
echo 🔗 API Endpoints:
echo    - Java Backend: http://localhost:8080/api
echo    - Rust Auth: http://localhost:3001/api
echo.
echo ✨ Features:
echo    - Server-side rendering with Next.js 14
echo    - TypeScript for type safety
echo    - Tailwind CSS for styling
echo    - React Query for data fetching
echo    - Framer Motion for animations
echo    - Dark/Light theme support
echo    - Role-based authentication
echo    - Form validation with Zod
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev