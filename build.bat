@echo off
echo ========================================
echo Student Management System - Build Script
echo ========================================

REM Set JAVA_HOME for this session
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Display Java version
echo Java version:
java -version
echo.

REM Clean and compile the project
echo Building project (clean compile)...
mvnw.cmd clean compile
if %ERRORLEVEL% NEQ 0 (
    echo Build failed! Check the error messages above.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build completed successfully! ✅
echo ========================================
echo.
echo To run the application:
echo   .\run.bat
echo.
echo To build and run in one step:
echo   .\mvnw.cmd spring-boot:run
echo.
pause