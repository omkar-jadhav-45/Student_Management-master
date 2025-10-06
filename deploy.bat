@echo off
echo =======================================
echo Student Management System - Deployment
echo =======================================

echo Building application...
call .\mvnw.cmd clean package -DskipTests -s settings-insecure.xml

if %errorlevel% neq 0 (
    echo ❌ Build failed!
    pause
    exit /b 1
)

echo ✅ Build successful!

echo Starting Docker deployment...
docker-compose up --build -d

if %errorlevel% equ 0 (
    echo ✅ Deployment successful!
    echo.
    echo 🌐 Services are running at:
    echo   Backend API: http://localhost:8080
    echo   React Frontend: http://localhost:3000
    echo   Next.js Frontend: http://localhost:3002
    echo   Rust Security: http://localhost:3001
    echo   MongoDB: http://localhost:27017
    echo.
    echo 📊 View logs: docker-compose logs -f
    echo 🛑 Stop services: docker-compose down
) else (
    echo ❌ Deployment failed!
    docker-compose logs
)

pause