@echo off
echo ========================================
echo Starting Java Spring Boot Application
echo ========================================

REM Set JAVA_HOME
set JAVA_HOME=C:\Program Files\Java\jdk-24

echo 🚀 Starting Java Spring Boot Application on port 8080...
echo 📊 Logs will be displayed below:
echo.
echo 🔗 Application URLs:
echo    - Main Application: http://localhost:8080
echo    - H2 Database Console: http://localhost:8080/h2-console
echo    - Student API: http://localhost:8080/student/*
echo.
echo 💾 H2 Database Connection:
echo    - JDBC URL: jdbc:h2:mem:studentdb
echo    - Username: (leave empty)
echo    - Password: (leave empty)
echo.
echo Press Ctrl+C to stop the application
echo.

REM Start the Java application
.\mvnw.cmd spring-boot:run