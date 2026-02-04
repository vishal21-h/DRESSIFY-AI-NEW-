# MongoDB Connection Test - Windows PowerShell

Write-Host "MongoDB Connection Test" -ForegroundColor Cyan
Write-Host "========================" -ForegroundColor Cyan
Write-Host ""

# Check 1: MongoDB Service
Write-Host "1. Checking MongoDB Service Status..." -ForegroundColor Yellow
try {
    $mongoService = Get-Service MongoDB -ErrorAction SilentlyContinue
    if ($mongoService) {
        if ($mongoService.Status -eq "Running") {
            Write-Host "✅ MongoDB Service is RUNNING" -ForegroundColor Green
        } else {
            Write-Host "❌ MongoDB Service is STOPPED" -ForegroundColor Red
        }
    } else {
        Write-Host "⚠️  MongoDB Service not found" -ForegroundColor Yellow
    }
} catch {
    Write-Host "⚠️  Could not check service status" -ForegroundColor Yellow
}

Write-Host ""

# Check 2: Port 27017
Write-Host "2. Checking MongoDB Port (27017)..." -ForegroundColor Yellow
try {
    $portCheck = Get-NetTCPConnection -LocalPort 27017 -ErrorAction SilentlyContinue
    if ($portCheck) {
        Write-Host "✅ Port 27017 is LISTENING" -ForegroundColor Green
    } else {
        Write-Host "❌ Port 27017 is NOT open" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ Port 27017 is NOT open" -ForegroundColor Red
}

Write-Host ""

# Check 3: Node Modules
Write-Host "3. Checking Node.js Packages..." -ForegroundColor Yellow
$backendPath = ".\backend\node_modules"
if (Test-Path $backendPath) {
    Write-Host "✅ Node modules installed" -ForegroundColor Green
    if (Test-Path "$backendPath\mongoose") {
        Write-Host "✅ Mongoose installed" -ForegroundColor Green
    }
} else {
    Write-Host "❌ Node modules not installed" -ForegroundColor Red
}

Write-Host ""

# Check 4: Configuration Files
Write-Host "4. Checking Configuration Files..." -ForegroundColor Yellow
if (Test-Path ".\backend\server.js") {
    Write-Host "✅ server.js found" -ForegroundColor Green
}
if (Test-Path ".\backend\routes\ai-hub.js") {
    Write-Host "✅ AI Hub routes found" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================" -ForegroundColor Cyan
Write-Host "Setup Instructions:" -ForegroundColor Green
Write-Host "1. Start MongoDB: mongod" -ForegroundColor White
Write-Host "2. Start Backend: cd backend; npm install; node server.js" -ForegroundColor White
Write-Host "3. Open ai-hub.html in browser" -ForegroundColor White
Write-Host "========================" -ForegroundColor Cyan
