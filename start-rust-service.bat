@echo off
echo ========================================
echo Starting Rust Security Service
echo ========================================

cd rust-security-service

echo 🚀 Starting Rust Security Service on port 3001...
echo 📊 Logs will be displayed below:
echo.
echo 🔗 Service will be available at: http://localhost:3001
echo 📋 Health check: http://localhost:3001/api/health
echo 🔑 Auth endpoints: http://localhost:3001/api/auth/*
echo.
echo Press Ctrl+C to stop the service
echo.

REM Start the Rust service
cargo run --release