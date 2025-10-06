# Student Management System with Rust Security

## 🚀 **Complete Hybrid Architecture**

This project implements a **secure Student Management System** using:
- **🦀 Rust** - High-performance security and authorization service
- **☕ Java Spring Boot** - Student management REST API
- **🛡️ JWT-based Authentication** - Secure token-based auth
- **🔐 Role-Based Access Control (RBAC)** - Fine-grained permissions
- **📊 H2 Database** - In-memory database for easy setup

---

## 🏗️ **Architecture Overview**

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Client App    │───▶│  Rust Security   │◀──▶│ Java Spring App │
│  (Frontend)     │    │    Service       │    │ (Student API)   │
│                 │    │  Port: 3001      │    │  Port: 8080     │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                              │                        │
                              ▼                        ▼
                       ┌──────────────┐        ┌──────────────┐
                       │   SQLite     │        │  H2 Database │
                       │ (Users/Auth) │        │  (Students)  │
                       └──────────────┘        └──────────────┘
```

---

## 🛠️ **Quick Start**

### **Option 1: Build Everything**
```bash
# Windows
build-all.bat

# Linux/Mac
chmod +x build-all.sh
./build-all.sh
```

### **Option 2: Start Services Separately**

#### 1. Start Rust Security Service
```bash
# Windows
start-rust-service.bat

# Linux/Mac  
cd rust-security-service
cargo run --release
```

#### 2. Start Java Application
```bash
# Windows
start-java-service.bat

# Linux/Mac
./mvnw spring-boot:run
```

---

## 🔐 **Security Features**

### **Authentication & Authorization**
- ✅ **JWT Token-based Authentication**
- ✅ **Password Hashing with Argon2**
- ✅ **Role-Based Access Control (RBAC)**
- ✅ **Permission-Based Authorization**
- ✅ **Account Lockout Protection**
- ✅ **Refresh Token Support**
- ✅ **Rate Limiting**
- ✅ **CORS Protection**

### **Default Roles & Permissions**

| Role | Permissions | Description |
|------|-------------|-------------|
| **admin** | All permissions | Full system access |
| **teacher** | student_read, student_write | Can view and edit students |
| **student** | student_read | Can only view student data |

### **Available Permissions**
- `student_read` - Read student information
- `student_write` - Create and update students  
- `student_delete` - Delete students
- `user_management` - Manage users and roles
- `system_admin` - Full system administration

---

## 📡 **API Endpoints**

### **🔑 Authentication Endpoints (Port 3001)**

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | Register new user | ❌ |
| POST | `/api/auth/login` | User login | ❌ |
| POST | `/api/auth/refresh` | Refresh access token | ❌ |
| POST | `/api/auth/logout` | User logout | ❌ |
| POST | `/api/auth/verify` | Verify JWT token | ❌ |
| GET | `/api/health` | Health check | ❌ |

### **👤 User Management Endpoints (Port 3001)**

| Method | Endpoint | Description | Required Permission |
|--------|----------|-------------|-------------------|
| GET | `/api/users` | Get all users | `user_management` |
| GET | `/api/users/{id}` | Get user by ID | `user_management` |
| PUT | `/api/users/{id}` | Update user | `user_management` |
| DELETE | `/api/users/{id}` | Delete user | `user_management` |

### **🎭 Role Management Endpoints (Port 3001)**

| Method | Endpoint | Description | Required Permission |
|--------|----------|-------------|-------------------|
| GET | `/api/roles` | Get all roles | `user_management` |
| POST | `/api/roles` | Create role | `user_management` |
| GET | `/api/roles/{id}` | Get role by ID | `user_management` |
| PUT | `/api/roles/{id}` | Update role | `user_management` |
| DELETE | `/api/roles/{id}` | Delete role | `user_management` |

### **🎓 Student Management Endpoints (Port 8080)**

| Method | Endpoint | Description | Required Permission |
|--------|----------|-------------|-------------------|
| GET | `/student/{id}` | Get student by ID | `student_read` |
| GET | `/student/getAllStudent` | Get all students | `student_read` |
| POST | `/student/addStudent` | Add new student | `student_write` |
| POST | `/student/updateStudent/{id}` | Update student | `student_write` |
| DELETE | `/student/{id}` | Delete student | `student_delete` |

---

## 🧪 **API Testing Examples**

### **1. Register a New User**
```bash
curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com", 
    "password": "securePassword123"
  }'
```

### **2. Login User**
```bash
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "password": "securePassword123"
  }'
```

**Response:**
```json
{
  "success": true,
  "data": {
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
    "refresh_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
    "token_type": "Bearer",
    "expires_in": 3600,
    "user": {
      "id": "uuid-here",
      "username": "john_doe",
      "email": "john@example.com",
      "roles": ["student"],
      "permissions": ["student_read"]
    }
  }
}
```

### **3. Access Student Data (with JWT token)**
```bash
curl -X GET http://localhost:8080/student/getAllStudent \
  -H "Authorization: Bearer YOUR_JWT_TOKEN_HERE"
```

### **4. Add New Student**
```bash
curl -X POST http://localhost:8080/student/addStudent \
  -H "Authorization: Bearer YOUR_JWT_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Jane",
    "lastName": "Smith",
    "division": "A",
    "branch": "Computer Science"
  }'
```

---

## 💾 **Database Access**

### **H2 Database Console**
- **URL**: http://localhost:8080/h2-console
- **JDBC URL**: `jdbc:h2:mem:studentdb`
- **Username**: (leave empty)
- **Password**: (leave empty)

### **SQLite Security Database**
- **Location**: `rust-security-service/security.db`
- **Tables**: users, roles, permissions, user_roles, role_permissions, refresh_tokens

---

## 🔧 **Configuration**

### **Rust Service Configuration** (`.env`)
```env
HOST=127.0.0.1
PORT=3001
DATABASE_URL=sqlite://security.db
JWT_SECRET=your-super-secret-jwt-key
JWT_EXPIRES_IN=3600
REFRESH_TOKEN_EXPIRES_IN=604800
JAVA_SERVICE_URL=http://localhost:8080
MAX_LOGIN_ATTEMPTS=5
LOCKOUT_DURATION_MINUTES=30
```

### **Java Application Configuration** (`application.properties`)
```properties
rust.security.service.url=http://localhost:3001
spring.security.enabled=true
```

---

## 🛡️ **Security Best Practices Implemented**

1. **🔐 Strong Password Hashing** - Argon2 algorithm
2. **🎫 JWT Token Security** - Short-lived access tokens + refresh tokens
3. **🚫 Account Lockout** - Protection against brute force attacks
4. **⚡ Rate Limiting** - Prevents API abuse
5. **🔄 CORS Protection** - Configurable cross-origin requests
6. **📊 Audit Logging** - Security events logging
7. **🎭 Principle of Least Privilege** - Users get minimum required permissions
8. **🔄 Token Rotation** - Refresh tokens can be rotated
9. **⏰ Session Management** - Tokens have expiration times
10. **🛡️ Input Validation** - All inputs are validated

---

## 🚨 **Error Handling**

The system provides comprehensive error responses:

```json
{
  "success": false,
  "data": null,
  "message": "Invalid credentials",
  "timestamp": "2025-10-04T00:00:00Z"
}
```

Common HTTP status codes:
- `200` - Success
- `201` - Created  
- `400` - Bad Request (validation errors)
- `401` - Unauthorized (invalid/missing token)
- `403` - Forbidden (insufficient permissions)
- `404` - Not Found
- `429` - Too Many Requests (rate limited)
- `500` - Internal Server Error

---

## 🎯 **Features Summary**

### ✅ **Completed Features**
- 🦀 **High-Performance Rust Security Service**
- ☕ **Java Spring Boot Student API** 
- 🔐 **JWT Authentication & Authorization**
- 🎭 **Role-Based Access Control**
- 📊 **In-Memory H2 Database**
- 🛡️ **Security Middleware Integration**
- 🚀 **Easy Build & Deploy Scripts**
- 📋 **Comprehensive API Documentation**
- 🧪 **API Testing Examples**

### 🚀 **Production Ready**
This system is built with production-grade security features and can be easily deployed to any environment that supports Rust and Java applications.

---

## 🎉 **Get Started Now!**

```bash
# Clone and build everything
git clone <your-repo>
cd Student_Management-master

# Windows users
build-all.bat

# Linux/Mac users  
chmod +x build-all.sh
./build-all.sh

# Start services
start-rust-service.bat  # Terminal 1
start-java-service.bat  # Terminal 2

# Test the API
curl http://localhost:3001/api/health
curl http://localhost:8080/h2-console
```

**🎊 Your secure Student Management System is ready!** 🎊