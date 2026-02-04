const axios = require('axios');

const API_URL = 'http://127.0.0.1:8000/api/auth';

// Test user data
const testUser = {
  fullname: 'Test User',
  email: `testuser${Date.now()}@example.com`,
  password: 'Test@12345'
};

async function testSignupAndLogin() {
  try {
    console.log('\n📋 Testing Signup & Login Flow\n');
    console.log('Test User:', testUser);

    // Step 1: Signup
    console.log('\n1️⃣  Attempting Signup...');
    const signupRes = await axios.post(`${API_URL}/signup`, {
      fullname: testUser.fullname,
      email: testUser.email,
      password: testUser.password
    });
    
    console.log('✅ Signup Successful!');
    console.log('Response:', signupRes.data);
    const signupToken = signupRes.data.token;

    // Step 2: Login with same credentials
    console.log('\n2️⃣  Attempting Login...');
    const loginRes = await axios.post(`${API_URL}/login`, {
      email: testUser.email,
      password: testUser.password
    });
    
    console.log('✅ Login Successful!');
    console.log('Response:', loginRes.data);
    const loginToken = loginRes.data.token;

    // Step 3: Verify token works
    console.log('\n3️⃣  Verifying Token...');
    const verifyRes = await axios.post(`${API_URL}/verify`, {}, {
      headers: { Authorization: `Bearer ${loginToken}` }
    });
    
    console.log('✅ Token Verification Successful!');
    console.log('User Data:', verifyRes.data.user);

    console.log('\n✨ All tests passed! Signup → Login flow works correctly.\n');
    process.exit(0);

  } catch (error) {
    console.error('\n❌ Test Failed!');
    if (error.response) {
      console.error('Status:', error.response.status);
      console.error('Data:', error.response.data);
    } else {
      console.error('Error:', error.message);
    }
    process.exit(1);
  }
}

testSignupAndLogin();
