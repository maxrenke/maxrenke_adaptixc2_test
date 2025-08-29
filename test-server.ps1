# AdaptixC2 Server Test Script
param(
    [string]$ServerUrl = "https://localhost:4321/endpoint",
    [string]$Password = "pass"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "AdaptixC2 Server Connectivity Test" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Check if server is reachable
Write-Host "[TEST 1] Testing server connectivity..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri $ServerUrl -Method GET -SkipCertificateCheck -TimeoutSec 10 -ErrorAction Stop
    Write-Host "✅ Server is reachable (Status: $($response.StatusCode))" -ForegroundColor Green
} catch {
    Write-Host "❌ Server is not reachable: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "   Make sure the server container is running: docker ps" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Test 2: Check Docker container status
Write-Host "[TEST 2] Checking Docker container status..." -ForegroundColor Yellow
$containerInfo = docker ps --filter "name=adaptix-server" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
if ($LASTEXITCODE -eq 0 -and $containerInfo -match "adaptix-server") {
    Write-Host "✅ AdaptixC2 server container is running" -ForegroundColor Green
    Write-Host $containerInfo
} else {
    Write-Host "❌ AdaptixC2 server container is not running" -ForegroundColor Red
    Write-Host "   Start the server with: start-adaptix.bat" -ForegroundColor Yellow
}

Write-Host ""

# Test 3: Check port accessibility  
Write-Host "[TEST 3] Testing port accessibility..." -ForegroundColor Yellow

$ports = @(4321, 8080, 4444)
foreach ($port in $ports) {
    try {
        $tcpClient = New-Object System.Net.Sockets.TcpClient
        $tcpClient.Connect("localhost", $port)
        Write-Host "✅ Port $port is accessible" -ForegroundColor Green
        $tcpClient.Close()
    } catch {
        Write-Host "❌ Port $port is not accessible" -ForegroundColor Red
    }
}

Write-Host ""

# Test 4: Check server logs for any errors
Write-Host "[TEST 4] Checking server logs..." -ForegroundColor Yellow
$logs = docker logs adaptix-server --tail 10 2>$null
if ($logs) {
    Write-Host "Recent server logs:" -ForegroundColor Green
    Write-Host $logs -ForegroundColor Gray
} else {
    Write-Host "❌ Cannot retrieve server logs" -ForegroundColor Red
}

Write-Host ""

# Test 5: Basic API test
Write-Host "[TEST 5] Testing basic API response..." -ForegroundColor Yellow
try {
    # Test the default 404 response
    $testUrl = "https://localhost:4321/"
    $response = Invoke-WebRequest -Uri $testUrl -Method GET -SkipCertificateCheck -TimeoutSec 5 -ErrorAction Stop
    if ($response.Headers.'Adaptix Version') {
        Write-Host "✅ Server is responding with Adaptix headers" -ForegroundColor Green
    } else {
        Write-Host "✅ Server is responding (might need proper API calls for full functionality)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "ℹ️  Basic HTTP test: $($_.Exception.Message)" -ForegroundColor Gray
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test Complete!" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. If all tests pass, your AdaptixC2 server is ready!" -ForegroundColor White
Write-Host "2. Connect using a compatible client or API calls" -ForegroundColor White
Write-Host "3. View real-time logs: docker logs adaptix-server -f" -ForegroundColor White
Write-Host "4. See TESTING_GUIDE.md for detailed usage instructions" -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
