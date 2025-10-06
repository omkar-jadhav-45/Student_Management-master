// Test script to verify admin user login
const axios = require('axios');

const RUST_API_BASE_URL = 'http://localhost:3001/api';

async function testAdminLogin() {
    try {
        console.log('Testing admin user login...');
        
        const response = await axios.post(`${RUST_API_BASE_URL}/auth/login`, {
            username: 'omkarnjadhav6898.in@gmail.com',
            password: '6898'
        });
        
        console.log('Login successful!');
        console.log('User info:', response.data.data.user);
        console.log('Access token received:', !!response.data.data.access_token);
        
        return response.data.data.access_token;
    } catch (error) {
        console.error('Login failed:', error.response?.data || error.message);
        return null;
    }
}

async function testUsersList(token) {
    try {
        console.log('\nTesting users list endpoint...');
        
        const response = await axios.get(`${RUST_API_BASE_URL}/users`, {
            headers: {
                'Authorization': `Bearer ${token}`
            }
        });
        
        console.log('Users list retrieved successfully:');
        console.log(response.data);
    } catch (error) {
        console.error('Users list failed:', error.response?.data || error.message);
    }
}

async function main() {
    const token = await testAdminLogin();
    
    if (token) {
        await testUsersList(token);
    }
}

main().catch(console.error);