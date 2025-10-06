@echo off
echo ========================================
echo Student Management System - Run Script
echo ========================================

REM Set JAVA_HOME for this session
set JAVA_HOME=C:\Program Files\Java\jdk-24

echo Starting Spring Boot application...
echo Access the application at: http://localhost:8080
echo Access H2 Database Console at: http://localhost:8080/h2-console
echo.
echo JDBC URL: jdbc:h2:mem:studentdb
echo Username: (leave empty)
echo Password: (leave empty)
echo.
echo Press Ctrl+C to stop the application
echo.

mvnw.cmd spring-boot:run