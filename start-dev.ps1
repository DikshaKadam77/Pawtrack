# start-dev.ps1
# Set JAVA_HOME correctly for Maven and start both Spring Boot backend and React frontend concurrently

# Set JAVA_HOME to ensure maven commands work correctly on Windows with spaces in JDK path
$env:JAVA_HOME = "C:\Program Files\Java\jdk-17"

Write-Host "--------------------------------------------------------" -ForegroundColor Cyan
Write-Host "🚀 PawTrack Local Development Launcher" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------" -ForegroundColor Cyan

# Check if port 3306 is reachable (is MySQL running?)
Write-Host "🔍 Verifying connection to MySQL database on port 3306..." -ForegroundColor Yellow
$connectionTest = Test-NetConnection -Port 3306 -ComputerName localhost -WarningAction SilentlyContinue
if ($connectionTest.TcpTestSucceeded -eq $true) {
    Write-Host "✅ MySQL is running on port 3306!" -ForegroundColor Green
} else {
    Write-Host "❌ WARNING: MySQL port 3306 is not reachable. Make sure MySQL service is started!" -ForegroundColor Red
}

# Start Backend in a separate process
Write-Host "🚀 Starting PawTrack Spring Boot Backend (Port 8080)..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit -Command `$env:JAVA_HOME='C:\Program Files\Java\jdk-17'; cd 'PawTrack(backend)'; .\mvnw.cmd spring-boot:run" -WindowStyle Normal

# Start Frontend in a separate process
Write-Host "🚀 Starting PawTrack React Frontend (Port 3000)..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit -Command cd 'pawtrack(frontend)'; npm start" -WindowStyle Normal

Write-Host "✨ Both servers are launching! Check the opened PowerShell windows." -ForegroundColor Cyan
Write-Host "--------------------------------------------------------" -ForegroundColor Cyan
