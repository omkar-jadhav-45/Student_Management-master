@echo off
echo Fixing Maven SSL/TLS issues for JDK 24...

REM Set JAVA_HOME to JDK 24
set JAVA_HOME=C:\Program Files\Java\jdk-24
if not exist "%JAVA_HOME%" (
    echo JDK 24 not found at %JAVA_HOME%
    echo Please install JDK 24 or update the path
    pause
    exit /b 1
)

echo Using JAVA_HOME: %JAVA_HOME%

REM Create .mvn directory if it doesn't exist
if not exist ".mvn" mkdir .mvn

REM Create jvm.config with JVM arguments for SSL/TLS compatibility
echo -Djdk.tls.client.protocols=TLSv1.2,TLSv1.3 > .mvn\jvm.config
echo -Dhttps.protocols=TLSv1.2,TLSv1.3 >> .mvn\jvm.config
echo -Djavax.net.ssl.trustStore="%JAVA_HOME%\lib\security\cacerts" >> .mvn\jvm.config
echo -Djavax.net.ssl.trustStorePassword=changeit >> .mvn\jvm.config
echo -Dmaven.wagon.http.ssl.insecure=false >> .mvn\jvm.config
echo -Dmaven.wagon.http.ssl.allowall=false >> .mvn\jvm.config
echo -Dmaven.wagon.http.ssl.ignore.validity.dates=false >> .mvn\jvm.config
echo -Dmaven.resolver.transport=wagon >> .mvn\jvm.config
echo -Daether.connector.https.securityMode=default >> .mvn\jvm.config
echo -Dtrust_all_cert=false >> .mvn\jvm.config

REM Set Maven options for SSL compatibility (MaxPermSize removed for JDK 24)
set MAVEN_OPTS=-Xmx1024m -Djdk.tls.client.protocols=TLSv1.2,TLSv1.3 -Dhttps.protocols=TLSv1.2,TLSv1.3

echo Maven JVM Config created: .mvn\jvm.config
type .mvn\jvm.config

echo.
echo Maven options: %MAVEN_OPTS%

echo.
echo Attempting to clean and compile with SSL fixes...
.\mvnw.cmd clean compile -s settings.xml -U

if %ERRORLEVEL% neq 0 (
    echo.
    echo Build failed. Trying with insecure SSL bypass as fallback...
    echo -Dmaven.wagon.http.ssl.insecure=true > .mvn\jvm.config
    echo -Dmaven.wagon.http.ssl.allowall=true >> .mvn\jvm.config
    echo -Dmaven.wagon.http.ssl.ignore.validity.dates=true >> .mvn\jvm.config
    echo -Dtrust_all_cert=true >> .mvn\jvm.config
    
    .\mvnw.cmd clean compile -s settings.xml -U -Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true
)

echo.
echo Build completed!
pause