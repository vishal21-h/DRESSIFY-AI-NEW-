#!/usr/bin/env powershell

# Dressify AI - MongoDB & Backend Setup Script
# Run this script in PowerShell as Admin to set up everything

Write-Host "`n=====================================" -ForegroundColor Cyan
Write-Host "Dressify AI - MongoDB & Backend Setup" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan

# Step 1: Check if MongoDB is installed
Write-Host "`n[1/6] Checking if MongoDB is installed..." -ForegroundColor Yellow
try {
  $mongodVersion = mongod --version 2>&1 | Select-Object -First 1
  Write-Host "✅ MongoDB found: $mongodVersion" -ForegroundColor Green
} catch {
  Write-Host "❌ MongoDB not found. Please install MongoDB Community Edition." -ForegroundColor Red
  Write-Host "   Download from: https://www.mongodb.com/try/download/community" -ForegroundColor Yellow
  Write-Host "   Run the .msi installer and follow the prompts." -ForegroundColor Yellow
  exit 1
}

# Step 2: Start MongoDB service
Write-Host "`n[2/6] Starting MongoDB service..." -ForegroundColor Yellow
try {
  net start MongoDB 2>&1 | Out-Null
  Write-Host "✅ MongoDB service started" -ForegroundColor Green
} catch {
  Write-Host "⚠️  MongoDB service may already be running" -ForegroundColor Yellow
}

# Step 3: Create .env file
Write-Host "`n[3/6] Creating backend configuration (.env)..." -ForegroundColor Yellow
$envPath = Join-Path $PSScriptRoot "backend\.env"
if (Test-Path $envPath) {
  Write-Host "✅ .env file already exists" -ForegroundColor Green
} else {
  @"
MONGODB_URI=mongodb://localhost:27017/dressify
JWT_SECRET=your_super_secret_key_change_this_in_production
PORT=8000
"@ | Out-File -FilePath $envPath -Encoding UTF8
  Write-Host "✅ Created .env file at $envPath" -ForegroundColor Green
}

# Step 4: Install backend dependencies
Write-Host "`n[4/6] Installing backend dependencies..." -ForegroundColor Yellow
Push-Location (Join-Path $PSScriptRoot "backend")
npm install 2>&1 | Select-Object -Last 5
if ($LASTEXITCODE -eq 0) {
  Write-Host "✅ Dependencies installed successfully" -ForegroundColor Green
} else {
  Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
  Pop-Location
  exit 1
}
Pop-Location

# Step 5: Start backend server
Write-Host "`n[5/6] Starting backend server..." -ForegroundColor Yellow
Write-Host "      (This will run in background)" -ForegroundColor Gray
Push-Location (Join-Path $PSScriptRoot "backend")
Start-Process node -ArgumentList "server.js" -NoNewWindow -PassThru | Out-Null
Start-Sleep -Seconds 3
Write-Host "✅ Backend server starting on http://127.0.0.1:8000" -ForegroundColor Green
Pop-Location

# Step 6: Seed database
Write-Host "`n[6/6] Seeding database with admin and products..." -ForegroundColor Yellow
Push-Location (Join-Path $PSScriptRoot "backend")

# Seed admin
Write-Host "    Seeding admin user..." -ForegroundColor Gray
node seed-admin.js 2>&1 | Select-Object -Last 3
if ($LASTEXITCODE -eq 0) {
  Write-Host "    ✅ Admin user seeded" -ForegroundColor Green
} else {
  Write-Host "    ⚠️  Could not seed admin (MongoDB may not be connected)" -ForegroundColor Yellow
}

# Seed products
Write-Host "    Seeding products..." -ForegroundColor Gray
node seed-products.js 2>&1 | Select-Object -Last 3
if ($LASTEXITCODE -eq 0) {
  Write-Host "    ✅ Products seeded" -ForegroundColor Green
} else {
  Write-Host "    ⚠️  Could not seed products (MongoDB may not be connected)" -ForegroundColor Yellow
}

Pop-Location

# Final message
Write-Host "`n=====================================" -ForegroundColor Cyan
Write-Host "Setup Complete! 🎉" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "`nNext Steps:" -ForegroundColor Yellow
Write-Host "1. Start frontend server in a new PowerShell window:"
Write-Host "   cd 'd:\Dressify Ai'" -ForegroundColor Cyan
Write-Host "   python -m http.server 3000" -ForegroundColor Cyan
Write-Host "`n2. Open browser and visit:"
Write-Host "   http://localhost:3000" -ForegroundColor Cyan
Write-Host "`n3. Test Login:"
Write-Host "   Email: shrvankad@gmail.com" -ForegroundColor Cyan
Write-Host "   Password: Shrvan@45" -ForegroundColor Cyan
Write-Host "`n4. Browse Products:"
Write-Host "   http://localhost:3000/products.html" -ForegroundColor Cyan
Write-Host "`n5. View Admin Dashboard:"
Write-Host "   http://localhost:3000/admin.html (after login)" -ForegroundColor Cyan
Write-Host "`n=====================================" -ForegroundColor Cyan
