# PowerShell script to set Java 21 environment variables
# Update the $java21Home variable below to match your Java 21 installation

# Example paths - update this to match your actual Java 21 installation:
# $java21Home = "C:\Program Files\Java\jdk-21"
# $java21Home = "C:\Program Files\Eclipse Adoptium\jdk-21.0.5.11-hotspot"
# $java21Home = "C:\Program Files\Microsoft\jdk-21.0.5.11-hotspot"

Write-Host "Java Upgrade to Java 21 LTS - Environment Setup" -ForegroundColor Green
Write-Host "=================================================" -ForegroundColor Green
Write-Host ""

Write-Host "Current Java version:" -ForegroundColor Yellow
try {
    java -version
} catch {
    Write-Host "Java not found in PATH" -ForegroundColor Red
}

Write-Host ""
Write-Host "Steps to complete the upgrade:" -ForegroundColor Cyan
Write-Host "1. Install Java 21 LTS from one of these sources:" -ForegroundColor White
Write-Host "   - Oracle JDK 21: https://www.oracle.com/java/technologies/javase/jdk21-archive-downloads.html"
Write-Host "   - Eclipse Adoptium: https://adoptium.net/temurin/releases/?version=21"
Write-Host "   - Microsoft OpenJDK: https://www.microsoft.com/openjdk"
Write-Host ""
Write-Host "2. Update the java21Home variable in this script"
Write-Host "3. Uncomment and run the environment setup section below"
Write-Host ""

# Uncomment and update the following lines after installing Java 21:
<#
$java21Home = "C:\Program Files\Java\jdk-21"  # Update this path!

if (Test-Path $java21Home) {
    $env:JAVA_HOME = $java21Home
    $env:PATH = "$java21Home\bin;$env:PATH"
    
    Write-Host "Java 21 environment variables set successfully!" -ForegroundColor Green
    Write-Host "JAVA_HOME = $env:JAVA_HOME" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "New Java version:" -ForegroundColor Yellow
    java -version
    
    Write-Host ""
    Write-Host "You can now build the project with:" -ForegroundColor Cyan
    Write-Host ".\mvnw.cmd clean compile" -ForegroundColor White
    Write-Host ".\mvnw.cmd test" -ForegroundColor White
    Write-Host ".\mvnw.cmd spring-boot:run" -ForegroundColor White
} else {
    Write-Host "Java 21 not found at: $java21Home" -ForegroundColor Red
    Write-Host "Please check the installation path and update the script."
}
#>

Write-Host ""
Write-Host "Press any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")