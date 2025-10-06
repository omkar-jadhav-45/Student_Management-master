@echo off
REM Batch script to set Java 21 environment variables
REM Update the JAVA21_HOME path below to match your Java 21 installation

REM Example paths - update these to match your actual Java 21 installation:
REM set JAVA21_HOME=C:\Program Files\Java\jdk-21
REM set JAVA21_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.5.11-hotspot
REM set JAVA21_HOME=C:\Program Files\Microsoft\jdk-21.0.5.11-hotspot

echo Please update the JAVA21_HOME variable in this script to point to your Java 21 installation
echo Then uncomment the appropriate line and run this script again.
echo.
echo Current Java version:
java -version
echo.
echo After installing Java 21 and updating this script, run:
echo set-java21-env.bat
echo.
pause

REM Uncomment and update the following lines after installing Java 21:
REM set JAVA21_HOME=C:\Program Files\Java\jdk-21
REM set JAVA_HOME=%JAVA21_HOME%
REM set PATH=%JAVA_HOME%\bin;%PATH%
REM echo Java 21 environment variables set successfully!
REM echo JAVA_HOME=%JAVA_HOME%
REM java -version