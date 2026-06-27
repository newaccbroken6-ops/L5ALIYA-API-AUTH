# Script PowerShell per testare l'API di autenticazione
# Uso: .\TEST_API.ps1

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  LINUX AUTH API - Test Script" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# URL del server (cambia se usi Render)
$API_URL = "http://localhost:3000"

Write-Host "[1] Testing server connection..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "$API_URL/login.html" -Method GET -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "    ✅ Server is RUNNING!" -ForegroundColor Green
    }
} catch {
    Write-Host "    ❌ Server NOT running!" -ForegroundColor Red
    Write-Host "    Start server with: npm start" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "[2] Please enter test data:" -ForegroundColor Yellow
$API_KEY = Read-Host "    Enter API Key (e.g., ContentalX-TEST-001)"
$HWID = Read-Host "    Enter HWID (e.g., TEST-HWID-12345)"

if ([string]::IsNullOrEmpty($API_KEY)) {
    Write-Host "    ❌ API Key cannot be empty!" -ForegroundColor Red
    exit 1
}

if ([string]::IsNullOrEmpty($HWID)) {
    $HWID = "TEST-HWID-DEFAULT"
    Write-Host "    Using default HWID: $HWID" -ForegroundColor Gray
}

Write-Host ""
Write-Host "[3] Validating API Key..." -ForegroundColor Yellow

$headers = @{
    "x-api-key" = $API_KEY
    "x-hwid" = $HWID
    "Content-Type" = "application/json"
}

try {
    $response = Invoke-RestMethod -Uri "$API_URL/api/validate-key" -Method POST -Headers $headers
    
    Write-Host ""
    Write-Host "===============================================" -ForegroundColor Green
    Write-Host "  ✅ VALIDATION SUCCESS!" -ForegroundColor Green
    Write-Host "===============================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Response Details:" -ForegroundColor Cyan
    Write-Host "  User ID: $($response.user.id)" -ForegroundColor White
    Write-Host "  Username: $($response.user.username)" -ForegroundColor White
    Write-Host "  Key ID: $($response.key.id)" -ForegroundColor White
    Write-Host "  Created At: $($response.key.created_at)" -ForegroundColor White
    Write-Host ""
    Write-Host "🎉 The API key is VALID and ready to use!" -ForegroundColor Green
    Write-Host ""
    
} catch {
    $statusCode = $_.Exception.Response.StatusCode.value__
    $errorBody = ""
    
    try {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $errorBody = $reader.ReadToEnd()
        $reader.Close()
    } catch {}
    
    Write-Host ""
    Write-Host "===============================================" -ForegroundColor Red
    Write-Host "  ❌ VALIDATION FAILED!" -ForegroundColor Red
    Write-Host "===============================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Status Code: $statusCode" -ForegroundColor Red
    Write-Host "Error: $errorBody" -ForegroundColor Red
    Write-Host ""
    
    if ($statusCode -eq 401) {
        Write-Host "Possible Reasons:" -ForegroundColor Yellow
        Write-Host "  • API key does not exist" -ForegroundColor Gray
        Write-Host "  • API key is banned" -ForegroundColor Gray
        Write-Host "  • API key is expired" -ForegroundColor Gray
        Write-Host "  • HWID mismatch (key locked to different PC)" -ForegroundColor Gray
        Write-Host "  • Max uses reached" -ForegroundColor Gray
    } elseif ($statusCode -eq 400) {
        Write-Host "Possible Reasons:" -ForegroundColor Yellow
        Write-Host "  • Missing API key or HWID in request" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "💡 TIP: Check the admin panel at $API_URL/admin.html" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""
