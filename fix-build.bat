@echo off
echo Fixing Java build SSL/TLS issues...

REM Set JAVA_HOME to JDK 21 (more stable than JDK 24)
set JAVA_HOME=C:\Program Files\Java\jdk-21

REM Alternative: If JDK 21 is not available, use JDK 17
if not exist "%JAVA_HOME%" (
    set JAVA_HOME=C:\Program Files\Java\jdk-17
)

REM Fallback to JDK 24 if others are not available
if not exist "%JAVA_HOME%" (
    set JAVA_HOME=C:\Program Files\Java\jdk-24
)

echo Using JAVA_HOME: %JAVA_HOME%

REM Set Maven options for SSL/TLS compatibility
set MAVEN_OPTS=-Djdk.tls.client.protocols=TLSv1.2 -Dhttps.protocols=TLSv1.2 -Djavax.net.ssl.trustStore="%JAVA_HOME%\lib\security\cacerts" -Djavax.net.ssl.trustStorePassword=changeit -Dmaven.wagon.http.ssl.insecure=false

echo Maven options: %MAVEN_OPTS%

REM Clean and compile with verbose output
echo Running Maven clean compile...
.\mvnw.cmd clean compile -X

echo Build completed!
pause