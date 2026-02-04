#!/bin/bash

# MongoDB Connection Test Script for Dressify AI Hub
# This script verifies MongoDB connectivity and displays connection status

echo "🔍 MongoDB Connection Test"
echo "=================================="
echo ""

# Check if MongoDB is running
echo "1️⃣  Checking if MongoDB is running..."
if command -v mongosh &> /dev/null; then
    echo "✅ Mongosh installed"
    mongosh --eval "db.adminCommand('ping')" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✅ MongoDB is running and accessible"
    else
        echo "❌ MongoDB is not responding"
        echo "   Start MongoDB with: mongod"
    fi
elif command -v mongo &> /dev/null; then
    echo "✅ MongoDB shell installed"
    mongo --eval "db.adminCommand('ping')" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✅ MongoDB is running and accessible"
    else
        echo "❌ MongoDB is not responding"
    fi
else
    echo "⚠️  MongoDB shell not found in PATH"
fi

echo ""
echo "2️⃣  Checking MongoDB port (27017)..."
if netstat -an | grep -q "27017"; then
    echo "✅ Port 27017 is listening"
else
    echo "❌ Port 27017 is not open"
    echo "   Make sure MongoDB daemon is running"
fi

echo ""
echo "3️⃣  Checking Node.js packages..."
if [ -d "backend/node_modules" ]; then
    echo "✅ Node modules installed"
    if [ -d "backend/node_modules/mongoose" ]; then
        echo "✅ Mongoose installed"
    else
        echo "⚠️  Mongoose not found - run: npm install mongoose"
    fi
else
    echo "❌ Node modules not installed"
    echo "   Run: cd backend && npm install"
fi

echo ""
echo "4️⃣  Connection Status:"
echo "   MongoDB URI: mongodb://localhost:27017/dressify"
echo "   Backend Port: 8000"
echo "   Frontend: ai-hub.html"

echo ""
echo "=================================="
echo "To start the system:"
echo "1. Open Terminal 1: mongod"
echo "2. Open Terminal 2: cd backend && node server.js"
echo "3. Open ai-hub.html in browser"
echo "=================================="
