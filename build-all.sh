#!/bin/bash

echo "======================================="
echo "Student Management System - Full Build"
echo "======================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Building Rust Security Service...${NC}"

# Navigate to Rust service directory
cd rust-security-service

# Check if Rust is installed
if ! command -v cargo &> /dev/null; then
    echo -e "${RED}❌ Rust/Cargo is not installed!${NC}"
    echo "Please install Rust from: https://rustup.rs/"
    exit 1
fi

echo "📦 Installing Rust dependencies..."
cargo build --release

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Rust security service built successfully!${NC}"
else
    echo -e "${RED}❌ Failed to build Rust security service${NC}"
    exit 1
fi

# Navigate back to root
cd ..

echo -e "${YELLOW}Building Java Spring Boot Application...${NC}"

# Set JAVA_HOME
export JAVA_HOME="C:/Program Files/Java/jdk-24"

# Build Java application
if [ -f "./mvnw" ]; then
    ./mvnw clean compile
else
    echo -e "${RED}❌ Maven wrapper not found!${NC}"
    exit 1
fi

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Java application built successfully!${NC}"
else
    echo -e "${RED}❌ Failed to build Java application${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}======================================="
echo "✅ Full Build Completed Successfully!"
echo "=======================================${NC}"
echo ""
echo "🚀 To start the services:"
echo "   1. Run the Rust security service: ./start-rust-service.sh"
echo "   2. Run the Java application: ./start-java-service.sh"
echo ""
echo "🔗 Service URLs:"
echo "   - Rust Security Service: http://localhost:3001"
echo "   - Java Application: http://localhost:8080"
echo "   - H2 Database Console: http://localhost:8080/h2-console"