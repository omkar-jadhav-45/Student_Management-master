# 🔐 Student Management System - API Key Authentication

## Overview

This Student Management System now includes a comprehensive API key authentication system that secures all API endpoints with industry-standard practices.

## 🚀 Features

### ✅ Complete API Key Management
- **Secure Key Generation**: Cryptographically secure random key generation
- **Key Lifecycle Management**: Create, activate, deactivate, and delete API keys
- **Expiration Support**: Optional key expiration with automatic cleanup
- **Usage Tracking**: Monitor key usage with timestamps and counters
- **Validation**: Real-time key validation with security checks

### 🛡️ Security Features
- **Stateless Authentication**: JWT-like stateless API key validation
- **Multiple Authentication Methods**: Header, query parameter, and Bearer token support
- **Rate Limiting Ready**: Usage tracking enables rate limiting implementation
- **Secure Storage**: Keys stored with secure hashing patterns
- **Audit Trail**: Complete usage tracking and timestamps

### 🔧 Management Features
- **RESTful API**: Complete CRUD operations for API key management
- **Statistics**: Key usage statistics and analytics
- **Bulk Operations**: Cleanup expired keys, bulk activation/deactivation
- **Search**: Find keys by name or partial matches

## 📋 Quick Start

### 1. Default Master Key
The system automatically creates a default master API key on startup:
```
API Key: sm-master-2024-key-12345
Header: X-API-Key
```

### 2. Test API Access
```bash
# Test with curl
curl -H "X-API-Key: sm-master-2024-key-12345" http://localhost:8080/students

# Test key validation
curl -H "X-API-Key: sm-master-2024-key-12345" http://localhost:8080/api/keys/validate
```

### 3. Create New API Keys
```bash
# Create a new API key
curl -X POST -H "X-API-Key: sm-master-2024-key-12345" \
     -H "Content-Type: application/json" \
     -d '{"name":"My App Key","description":"API key for my application"}' \
     http://localhost:8080/api/keys/create

# Create key with expiration
curl -X POST -H "X-API-Key: sm-master-2024-key-12345" \
     -H "Content-Type: application/json" \
     -d '{"name":"Temp Key","description":"Temporary key","expiresAt":"2024-12-31T23:59:59"}' \
     http://localhost:8080/api/keys/create
```

## 🛠️ API Endpoints

### 🔑 API Key Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/keys` | List all API keys (without key values) |
| `GET` | `/api/keys/active` | List only active API keys |
| `GET` | `/api/keys/stats` | Get API key statistics |
| `GET` | `/api/keys/validate` | Validate current API key |
| `POST` | `/api/keys/create` | Create new API key |
| `PUT` | `/api/keys/{keyId}` | Update API key details |
| `PUT` | `/api/keys/{keyId}/activate` | Activate an API key |
| `PUT` | `/api/keys/{keyId}/deactivate` | Deactivate an API key |
| `DELETE` | `/api/keys/{keyId}` | Delete an API key |
| `POST` | `/api/keys/cleanup` | Clean up expired keys |

### 🎓 Protected Student Endpoints
All student endpoints now require API key authentication:

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/students` | List all students |
| `GET` | `/students/{id}` | Get student by ID |
| `POST` | `/students` | Create new student |
| `PUT` | `/students/{id}` | Update student |
| `DELETE` | `/students/{id}` | Delete student |

### 👥 Protected User Endpoints
All user management endpoints require API key authentication:

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/users` | List all users |
| `GET` | `/users/{id}` | Get user by ID |
| `POST` | `/users` | Create new user |
| `PUT` | `/users/{id}` | Update user |
| `DELETE` | `/users/{id}` | Delete user |

## 🔐 Authentication Methods

### 1. Header Authentication (Recommended)
```bash
curl -H "X-API-Key: your-api-key-here" http://localhost:8080/api/endpoint
```

### 2. Query Parameter (Less Secure)
```bash
curl "http://localhost:8080/api/endpoint?apiKey=your-api-key-here"
```

### 3. Bearer Token
```bash
curl -H "Authorization: Bearer your-api-key-here" http://localhost:8080/api/endpoint
```

## 📊 API Key Response Format

### Create API Key Response
```json
{
  "success": true,
  "message": "API key created successfully",
  "apiKey": {
    "id": 1,
    "keyValue": "sm-AbC123XyZ789...",
    "name": "My App Key",
    "description": "API key for my application",
    "active": true,
    "createdAt": "2024-01-15T10:30:00",
    "expiresAt": null,
    "lastUsedAt": null,
    "usageCount": 0,
    "isExpired": false
  }
}
```

### List API Keys Response
```json
{
  "success": true,
  "count": 2,
  "apiKeys": [
    {
      "id": 1,
      "keyPrefix": "sm-AbC12...",
      "name": "Master Key",
      "description": "Default master API key",
      "active": true,
      "createdAt": "2024-01-15T10:00:00",
      "expiresAt": null,
      "lastUsedAt": "2024-01-15T11:30:00",
      "usageCount": 15,
      "isExpired": false
    }
  ]
}
```

### Statistics Response
```json
{
  "success": true,
  "stats": {
    "totalKeys": 5,
    "activeKeys": 4,
    "inactiveKeys": 1,
    "lastUsed": "2024-01-15T11:30:00"
  }
}
```

## 🚨 Error Responses

### Invalid API Key
```json
{
  "error": "Invalid or expired API key",
  "code": "INVALID_API_KEY"
}
```

### Missing API Key
```json
{
  "error": "API key required",
  "code": "MISSING_API_KEY"
}
```

## 🔧 Configuration

### Application Properties
The following properties can be configured in `application.properties`:

```properties
# API Key Configuration
api.key.header.name=X-API-Key
api.key.default.master=sm-master-2024-key-12345
api.key.length=32
```

### Database Schema
The API key system uses the following database table:

```sql
CREATE TABLE api_key (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    key_value VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NULL,
    last_used_at TIMESTAMP NULL,
    usage_count BIGINT DEFAULT 0
);
```

## 🛡️ Security Best Practices

### 1. Key Management
- ✅ Store API keys securely
- ✅ Rotate keys regularly
- ✅ Use HTTPS in production
- ✅ Implement rate limiting
- ✅ Monitor key usage

### 2. Key Distribution
- ✅ Never log API keys
- ✅ Use environment variables
- ✅ Implement key rotation
- ✅ Use short expiration times for temporary keys

### 3. Production Configuration
```properties
# Production settings
api.key.default.master=${API_MASTER_KEY}
spring.datasource.url=${DATABASE_URL}
server.ssl.enabled=true
```

## 🔄 Migration from Previous Version

### For Existing Applications
1. **Update Dependencies**: All Spring Boot 3.x dependencies are included
2. **Database Migration**: API key table is created automatically
3. **Authentication**: Add API key header to existing requests
4. **Testing**: Use the default master key for initial testing

### Breaking Changes
- All API endpoints now require authentication
- CSRF protection is disabled for API endpoints
- Session management is stateless

## 🧪 Testing

### Unit Testing with API Keys
```java
@Test
public void testWithApiKey() {
    mockMvc.perform(get("/students")
            .header("X-API-Key", "test-api-key"))
           .andExpect(status().isOk());
}
```

### Integration Testing
```bash
# Run with test profile
mvn test -Dspring.profiles.active=test
```

## 📈 Monitoring and Analytics

### Key Usage Statistics
- Track usage patterns
- Monitor authentication failures
- Analyze key performance
- Identify unused keys

### Health Checks
```bash
curl -H "X-API-Key: your-key" http://localhost:8080/actuator/health
```

## 🐛 Troubleshooting

### Common Issues

1. **"Invalid API Key" Error**
   - Check key spelling and format
   - Verify key is active and not expired
   - Ensure correct header name

2. **"Missing API Key" Error**
   - Add X-API-Key header to request
   - Check endpoint requires authentication

3. **Database Connection Issues**
   - Verify H2 database configuration
   - Check application.properties settings

### Debug Mode
Enable debug logging in `application.properties`:
```properties
logging.level.com.anytimedeveloper.student_management.Security=DEBUG
```

## 🚀 Deployment

### Docker Deployment
```dockerfile
FROM openjdk:21-jdk-slim
COPY target/Student_Management-*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app.jar"]
```

### Environment Variables
```bash
export API_MASTER_KEY="your-secure-master-key"
export DATABASE_URL="your-database-url"
java -jar Student_Management.jar
```

## 📚 Additional Resources

- [Spring Security Documentation](https://spring.io/projects/spring-security)
- [API Security Best Practices](https://owasp.org/www-project-api-security/)
- [Spring Boot 3.x Migration Guide](https://github.com/spring-projects/spring-boot/wiki/Spring-Boot-3.0-Migration-Guide)

---

## 🎯 System Status

✅ **Java 21 LTS Upgrade**: Complete  
✅ **Spring Boot 3.3.5**: Complete  
✅ **API Key Authentication**: Complete  
✅ **Security Configuration**: Complete  
✅ **Database Integration**: Complete  
✅ **RESTful API**: Complete  
✅ **Documentation**: Complete  

**Next Steps**: Deploy to production and configure monitoring!