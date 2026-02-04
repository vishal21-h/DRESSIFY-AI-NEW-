#!/usr/bin/env node

/**
 * Dressify AI - Endpoint Tester
 * Tests all API endpoints to verify backend is working
 */

const http = require('http');

const API_URL = 'http://127.0.0.1:8000';

// Color codes for console output
const colors = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m'
};

function log(message, color = 'reset') {
  console.log(`${colors[color]}${message}${colors.reset}`);
}

async function testEndpoint(method, path, data = null) {
  return new Promise((resolve) => {
    const url = new URL(path, API_URL);
    const options = {
      hostname: url.hostname,
      port: url.port,
      path: url.pathname + url.search,
      method: method,
      headers: {
        'Content-Type': 'application/json'
      }
    };

    const req = http.request(options, (res) => {
      let responseData = '';

      res.on('data', (chunk) => {
        responseData += chunk;
      });

      res.on('end', () => {
        resolve({
          status: res.statusCode,
          headers: res.headers,
          body: responseData
        });
      });
    });

    req.on('error', (error) => {
      resolve({
        status: 'ERROR',
        error: error.message
      });
    });

    if (data) {
      req.write(JSON.stringify(data));
    }

    req.end();
  });
}

async function runTests() {
  log('\n╔════════════════════════════════════════════════════════════╗', 'cyan');
  log('║         Dressify AI - API Endpoint Tester                  ║', 'cyan');
  log('╚════════════════════════════════════════════════════════════╝\n', 'cyan');

  log(`Testing: ${API_URL}\n`, 'yellow');

  // Test 1: Health Check
  log('Test 1: Health Check', 'blue');
  let response = await testEndpoint('GET', '/health');
  if (response.status === 200) {
    log('✅ PASS: Backend is running\n', 'green');
  } else {
    log(`❌ FAIL: Status ${response.status}\n`, 'red');
  }

  // Test 2: Get Fashion Items
  log('Test 2: Get Fashion Items', 'blue');
  response = await testEndpoint('GET', '/api/fashion/items');
  if (response.status === 200) {
    log('✅ PASS: Fashion items endpoint working\n', 'green');
  } else {
    log(`❌ FAIL: Status ${response.status}\n`, 'red');
  }

  // Test 3: AI Chat
  log('Test 3: AI Chat', 'blue');
  response = await testEndpoint('POST', '/api/ai/chat', {
    userId: 'test-user',
    message: 'What should I wear today?'
  });
  if (response.status === 200) {
    log('✅ PASS: AI chat endpoint working\n', 'green');
  } else {
    log(`❌ FAIL: Status ${response.status}\n`, 'red');
  }

  // Test 4: AI Recommendations
  log('Test 4: AI Recommendations', 'blue');
  response = await testEndpoint('POST', '/api/ai/recommendations', {
    userId: 'test-user',
    preferences: 'casual',
    budget: '$50-$100',
    style: 'Casual',
    occasion: 'Everyday wear'
  });
  if (response.status === 200) {
    log('✅ PASS: Recommendations endpoint working\n', 'green');
  } else {
    log(`❌ FAIL: Status ${response.status}\n`, 'red');
  }

  // Test 5: AI Health
  log('Test 5: AI Backend Health', 'blue');
  response = await testEndpoint('GET', '/api/ai/health');
  if (response.status === 200) {
    const data = JSON.parse(response.body);
    log(`✅ PASS: ${data.pythonBackend ? 'Python backend online' : 'Python backend offline (fallback mode)'}\n`, 'green');
  } else {
    log(`❌ FAIL: Status ${response.status}\n`, 'red');
  }

  // Test 6: Upload List
  log('Test 6: List Uploaded Images', 'blue');
  response = await testEndpoint('GET', '/api/upload/list');
  if (response.status === 200) {
    log('✅ PASS: Upload list endpoint working\n', 'green');
  } else {
    log(`❌ FAIL: Status ${response.status}\n`, 'red');
  }

  log('═════════════════════════════════════════════════════════════', 'cyan');
  log('Testing complete! ✅', 'green');
  log('═════════════════════════════════════════════════════════════\n', 'cyan');
  log('Next steps:', 'yellow');
  log('1. Open ai-hub.html in your browser', 'reset');
  log('2. Upload an image to test upload functionality', 'reset');
  log('3. Fill in preferences and get AI recommendations', 'reset');
  log('4. Chat with the fashion AI\n', 'reset');
}

// Run tests
runTests().catch(console.error);
