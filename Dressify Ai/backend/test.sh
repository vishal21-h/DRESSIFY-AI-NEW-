#!/bin/bash

# Dressify AI Backend Test Script

echo "🧪 Testing Dressify AI Backend..."
echo "=================================="

# Test 1: Health Check
echo -e "\n✓ Test 1: Backend Health Check"
curl -s http://127.0.0.1:8000/health | jq '.'

# Test 2: List Fashion Items
echo -e "\n✓ Test 2: Get Fashion Items"
curl -s http://127.0.0.1:8000/api/fashion/items | jq '.'

# Test 3: AI Health Check (requires Python backend running)
echo -e "\n✓ Test 3: AI Backend Health Check"
curl -s http://127.0.0.1:8000/api/ai/health | jq '.'

# Test 4: Test Image List (should be empty initially)
echo -e "\n✓ Test 4: List Uploaded Images"
curl -s http://127.0.0.1:8000/api/upload/list | jq '.'

echo -e "\n=================================="
echo "✅ All tests completed!"
echo "=================================="
