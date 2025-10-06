# How to Fix Build Issues

## Issues Found and Fixed:

### 1. JAVA_HOME Environment Variable
**Problem**: Maven wrapper couldn't find Java installation
**Solution**: Set JAVA_HOME environment variable

#### For Windows (PowerShell):
```powershell
$env:JAVA_HOME="C:\Program Files\Java\jdk-24"
```

#### For Windows (Command Prompt):
```cmd
set JAVA_HOME=C:\Program Files\Java\jdk-24
```

#### Permanent Solution:
1. Open System Properties → Advanced → Environment Variables
2. Add new System Variable:
   - Variable Name: `JAVA_HOME`
   - Variable Value: `C:\Program Files\Java\jdk-24`

### 2. SSL/Network Issues with Maven Wrapper
**Problem**: SSL certificate issues when downloading Maven
**Solution**: Updated maven-wrapper.properties to use alternative repository

### 3. JDK Compatibility Warnings
**Problem**: JDK 24 with Maven 3.8.7 shows deprecation warnings
**Solution**: These are warnings only and don't affect functionality

## Quick Build Commands:

### Option 1: Using the provided build.bat
```cmd
.\build.bat
```

### Option 2: Manual command with JAVA_HOME
```powershell
$env:JAVA_HOME="C:\Program Files\Java\jdk-24"; .\mvnw.cmd clean compile
```

### Option 3: Run the application
```powershell
$env:JAVA_HOME="C:\Program Files\Java\jdk-24"; .\mvnw.cmd spring-boot:run
```

## All Issues Resolved ✅

The project now compiles successfully with:
- H2 in-memory database (no external DB required)
- No authentication/authorization
- No email validation
- Simple student management with basic fields only

Ready to use!