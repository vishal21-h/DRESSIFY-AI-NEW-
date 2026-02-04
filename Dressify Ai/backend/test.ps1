# Dressify AI Backend Test Script (Windows PowerShell)

Write-Host "🧪 Testing Dressify AI Backend..." -ForegroundColor Cyan
Write-Host "=================================="

$baseUrl = "http://127.0.0.1:8000"

# Test 1: Health Check
Write-Host "`n✓ Test 1: Backend Health Check" -ForegroundColor Green
try {
    $response = Invoke-WebRequest -Uri "$baseUrl/health" -Method Get -ErrorAction Stop
    Write-Host $response.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
} catch {
    Write-Host "❌ Error: $_" -ForegroundColor Red
}

# Test 2: List Fashion Items
Write-Host "`n✓ Test 2: Get Fashion Items" -ForegroundColor Green
try {
    $response = Invoke-WebRequest -Uri "$baseUrl/api/fashion/items" -Method Get -ErrorAction Stop
    Write-Host $response.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
} catch {
    Write-Host "❌ Error: $_" -ForegroundColor Red
}

# Test 3: AI Health Check
Write-Host "`n✓ Test 3: AI Backend Health Check" -ForegroundColor Green
try {
    $response = Invoke-WebRequest -Uri "$baseUrl/api/ai/health" -Method Get -ErrorAction Stop
    Write-Host $response.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
} catch {
    Write-Host "⚠️  Warning: AI backend might not be running yet" -ForegroundColor Yellow
}

# Test 4: List Uploaded Images
Write-Host "`n✓ Test 4: List Uploaded Images" -ForegroundColor Green
try {
    $response = Invoke-WebRequest -Uri "$baseUrl/api/upload/list" -Method Get -ErrorAction Stop
    Write-Host $response.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
} catch {
    Write-Host "❌ Error: $_" -ForegroundColor Red
}

Write-Host "`n=================================="
Write-Host "✅ All tests completed!" -ForegroundColor Green
Write-Host "=================================="
