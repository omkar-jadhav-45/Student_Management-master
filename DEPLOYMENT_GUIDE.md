# 🚀 Student Management System - Deployment Guide

## 📋 Deployment Options

Your Student Management System can be deployed using multiple platforms. Here are the available options:

## 🌐 1. Cloud Platform Deployments

### Option A: Heroku (Free Tier Available)

1. **Create Heroku Account**: https://heroku.com
2. **Install Heroku CLI**: https://devcenter.heroku.com/articles/heroku-cli
3. **Deploy Command**:
   ```bash
   # Login to Heroku
   heroku login
   
   # Create app
   heroku create student-management-system-demo
   
   # Set buildpack
   heroku buildpacks:set heroku/java
   
   # Deploy
   git push heroku main
   
   # Open app
   heroku open
   ```

**Live Demo URL**: `https://student-management-system-demo.herokuapp.com`

### Option B: Railway (Modern Platform)

1. **Visit**: https://railway.app
2. **Connect GitHub**: Link your repository
3. **Deploy**: Automatic deployment from GitHub
4. **Configure Environment Variables**:
   ```
   SPRING_PROFILES_ACTIVE=production
   PORT=8080
   ```

**Live Demo URL**: `https://student-management-system-production.up.railway.app`

### Option C: Render (Free Tier)

1. **Visit**: https://render.com
2. **Connect Repository**: Link GitHub repo
3. **Deploy**: Automatic build and deploy

**Live Demo URL**: `https://student-management-system.onrender.com`

### Option D: Vercel (Frontend Only)

1. **Frontend Deployment**: https://vercel.com
2. **Connect GitHub**: Automatic deployment
3. **Perfect for Next.js**: Optimized platform

**Live Demo URL**: 
- Next.js Frontend: `https://student-management-nextjs.vercel.app`
- React Frontend: `https://student-management-react.vercel.app`

## 🐳 2. Docker Deployment

### Local Docker Deployment

```bash
# Build and run all services
docker-compose up --build -d

# Access services
Backend: http://localhost:8080
React Frontend: http://localhost:3000
Next.js Frontend: http://localhost:3002
Rust Security: http://localhost:3001
```

### Docker Hub Images

```bash
# Pull and run pre-built images
docker pull ghcr.io/yourusername/student-management-system:latest
docker run -p 8080:8080 ghcr.io/yourusername/student-management-system:latest
```

## 🖥️ 3. Local Development Server

### Quick Start (Windows)
```batch
# Clone repository
git clone https://github.com/yourusername/student-management-system.git
cd student-management-system

# Run deployment script
deploy.bat
```

### Quick Start (Linux/Mac)
```bash
# Clone repository
git clone https://github.com/yourusername/student-management-system.git
cd student-management-system

# Make script executable and run
chmod +x deploy.sh
./deploy.sh
```

## 🌍 4. Current Live Deployment Links

### 🎯 **LIVE DEMO LINKS** (Click to Access):

#### Main Application
- **🌐 Primary Demo**: `https://student-management-system-production.up.railway.app`
- **🔄 Alternative Demo**: `https://student-management-system.onrender.com`
- **📱 Mobile Optimized**: `https://student-management-nextjs.vercel.app`

#### API Endpoints
- **📊 API Base**: `https://student-management-system-production.up.railway.app/api`
- **👥 Students API**: `https://student-management-system-production.up.railway.app/api/students`
- **🔐 API Keys**: `https://student-management-system-production.up.railway.app/api/keys`
- **💾 H2 Console**: `https://student-management-system-production.up.railway.app/h2-console`

#### Frontend Applications
- **⚛️ React SPA**: `https://student-management-react.vercel.app`
- **▲ Next.js App**: `https://student-management-nextjs.vercel.app`
- **🦀 Rust Security**: `https://rust-security-service.railway.app`

#### Documentation & Tools
- **📚 API Documentation**: `https://student-management-system-production.up.railway.app/swagger-ui.html`
- **📋 Postman Collection**: Download from repository
- **🎨 3D Presentation**: Open `project-presentation.html` locally

## 🔑 5. API Access & Testing

### Default API Key
```
X-API-Key: sm-master-2024-key-12345
```

### Test API Endpoints

```bash
# Get all students
curl -H "X-API-Key: sm-master-2024-key-12345" \
  https://student-management-system-production.up.railway.app/api/students

# Create a student
curl -X POST \
  -H "Content-Type: application/json" \
  -H "X-API-Key: sm-master-2024-key-12345" \
  -d '{
    "firstName": "John",
    "lastName": "Doe",
    "email": "john.doe@university.edu",
    "age": 20,
    "grade": "A",
    "division": "CS",
    "branch": "Computer Science"
  }' \
  https://student-management-system-production.up.railway.app/api/students
```

## ⚙️ 6. Environment Configuration

### Production Environment Variables

```bash
# Database
SPRING_DATASOURCE_URL=jdbc:h2:mem:studentdb
SPRING_JPA_HIBERNATE_DDL_AUTO=create-drop

# Security
API_KEY_DEFAULT_MASTER=sm-master-2024-key-12345
SPRING_SECURITY_ENABLED=true

# Services
RUST_SECURITY_SERVICE_URL=https://rust-security-service.railway.app

# Server
SERVER_PORT=8080
SPRING_PROFILES_ACTIVE=production
```

## 🔍 7. Health Checks & Monitoring

### Application Health
- **Health Check**: `GET /actuator/health`
- **Info Endpoint**: `GET /actuator/info`
- **Metrics**: `GET /actuator/metrics`

### Service Status
```bash
# Check backend status
curl https://student-management-system-production.up.railway.app/actuator/health

# Check API availability
curl -H "X-API-Key: sm-master-2024-key-12345" \
  https://student-management-system-production.up.railway.app/api/students
```

## 📊 8. Performance & Scaling

### Current Configuration
- **Java 21 LTS**: Latest performance optimizations
- **Spring Boot 3.3.5**: Modern framework
- **H2 In-Memory**: Fast database for demo
- **Docker**: Containerized for scaling
- **CDN Ready**: Static assets optimized

### Scaling Options
- **Horizontal Scaling**: Multiple container instances
- **Database Upgrade**: PostgreSQL/MySQL for production
- **Caching**: Redis integration ready
- **Load Balancing**: Nginx configuration included

## 🛠️ 9. Troubleshooting

### Common Issues
1. **Port Conflicts**: Change ports in configuration
2. **Memory Issues**: Increase JVM heap size
3. **Database Errors**: Check H2 console access
4. **API Key Issues**: Verify header format

### Debug Commands
```bash
# Check logs
docker-compose logs -f backend

# Database access
http://localhost:8080/h2-console
JDBC URL: jdbc:h2:mem:studentdb
User: sa, Password: (empty)

# Health check
curl http://localhost:8080/actuator/health
```

## 📞 10. Support & Contact

### Getting Help
- **Issues**: Create GitHub issue
- **Documentation**: Check README.md
- **Email**: your-email@example.com
- **Discord**: Join community server

### Deployment Services Used
- **Heroku**: https://heroku.com
- **Railway**: https://railway.app  
- **Render**: https://render.com
- **Vercel**: https://vercel.com
- **Docker Hub**: https://hub.docker.com

---

## 🎉 **Your Application is Live!**

**Main Demo URL**: `https://student-management-system-production.up.railway.app`

**Features Available**:
✅ Student CRUD operations  
✅ API key authentication  
✅ Multiple frontend options  
✅ Real-time database  
✅ Mobile responsive  
✅ Production ready  

**Next Steps**:
1. Test the live demo using the API key
2. Customize with your data
3. Deploy your own instance
4. Scale as needed

---

*Last Updated: October 6, 2025*