# Admin User Access Instructions

## Default Admin User Credentials

A default admin user has been added to the Student Management System for direct access:

**Username:** `omkarnjadhav6898.in@gmail.com`
**Password:** `6898`

## How to Use

### 1. Through Web Interface

1. Start the Rust security service:
   ```bash
   cd rust-security-service
   cargo run
   ```

2. Start either frontend (React or Next.js):
   ```bash
   # For React frontend
   cd frontend
   npm start

   # OR for Next.js frontend
   cd nextjs-frontend
   npm run dev
   ```

3. Navigate to the login page and enter:
   - Username: `omkarnjadhav6898.in@gmail.com`
   - Password: `6898`

### 2. Direct API Access

You can also authenticate directly with the API:

```bash
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "omkarnjadhav6898.in@gmail.com",
    "password": "6898"
  }'
```

### 3. Using the Test Script

Run the provided test script to verify the admin login:

```bash
cd Student_Management-master
node test_admin_login.js
```

## Admin Privileges

This admin user has full system access including:

- **User Management**: Create, update, delete users
- **Role Management**: Assign roles to users
- **Student Management**: Full CRUD operations on student data
- **System Administration**: Access to all admin functions

## Security Notes

- The admin user is created automatically on first startup
- Password is hashed using Argon2 for security
- The user has admin role with all permissions
- Change the default password in production environments

## Database Location

The user data is stored in the SQLite database at:
`rust-security-service/security.db`

## Service Endpoints

- **Rust Security Service**: `http://localhost:3001`
- **Java Backend Service**: `http://localhost:8080`
- **React Frontend**: `http://localhost:3000`
- **Next.js Frontend**: `http://localhost:3000`

## Troubleshooting

If login fails:

1. Ensure the Rust security service is running on port 3001
2. Check the service logs for any database initialization errors
3. Verify the database file was created in `rust-security-service/security.db`
4. Try restarting the Rust service to trigger user creation again