@echo off
echo =======================================
echo Student Management System - Full Build
echo =======================================

echo Building Rust Security Service...
cd rust-security-service

REM Check if Rust is installed
cargo --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Rust/Cargo is not installed!
    echo Please install Rust from: https://rustup.rs/
    pause
    exit /b 1
)

echo 📦 Installing Rust dependencies...
cargo build --release

if %errorlevel% equ 0 (
    echo ✅ Rust security service built successfully!
) else (
    echo ❌ Failed to build Rust security service
    pause
    exit /b 1
)

REM Navigate back to root
cd ..

echo Building Java Spring Boot Application...

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

REM Build Java application
if exist ".\mvnw.cmd" (
    .\mvnw.cmd clean compile
) else (
    echo ❌ Maven wrapper not found!
    pause
    exit /b 1
)

if %errorlevel% equ 0 (
    echo ✅ Java application built successfully!
) else (
    echo ❌ Failed to build Java application
    pause
    exit /b 1
)

echo.
echo =======================================
echo ✅ Full Build Completed Successfully!
echo =======================================
echo.
echo 🚀 To start the services:
echo    1. Run the Rust security service: start-rust-service.bat
echo    2. Run the Java application: start-java-service.bat
echo.
echo 🔗 Service URLs:
echo    - Rust Security Service: http://localhost:3001
echo    - Java Application: http://localhost:8080
echo    - H2 Database Console: http://localhost:8080/h2-console
echo.
pause