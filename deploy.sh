#!/bin/bash
echo "======================================="
echo "Student Management System - Deployment"
echo "======================================="

echo "Building application..."
./mvnw clean package -DskipTests

if [ $? -ne 0 ]; then
    echo "❌ Build failed!"
    exit 1
fi

echo "✅ Build successful!"

echo "Starting Docker deployment..."
docker-compose up --build -d

if [ $? -eq 0 ]; then
    echo "✅ Deployment successful!"
    echo ""
    echo "🌐 Services are running at:"
    echo "  Backend API: http://localhost:8080"
    echo "  React Frontend: http://localhost:3000"
    echo "  Next.js Frontend: http://localhost:3002"
    echo "  Rust Security: http://localhost:3001"
    echo "  MongoDB: http://localhost:27017"
    echo ""
    echo "📊 View logs: docker-compose logs -f"
    echo "🛑 Stop services: docker-compose down"
else
    echo "❌ Deployment failed!"
    docker-compose logs
fi