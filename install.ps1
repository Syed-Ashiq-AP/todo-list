# Installation and Setup Script for Windows PowerShell

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Task Manager - Installation Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
Write-Host "Checking prerequisites..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js is installed: $nodeVersion" -ForegroundColor Green
}
catch {
    Write-Host "✗ Node.js is not installed. Please install Node.js from https://nodejs.org/" -ForegroundColor Red
    exit 1
}

# Check if npm is installed
try {
    $npmVersion = npm --version
    Write-Host "✓ npm is installed: $npmVersion" -ForegroundColor Green
}
catch {
    Write-Host "✗ npm is not installed" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installing Backend Dependencies" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Set-Location -Path "backend"

if (Test-Path "node_modules") {
    Write-Host "node_modules already exists. Skipping installation." -ForegroundColor Yellow
}
else {
    Write-Host "Installing backend packages..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Backend dependencies installed successfully" -ForegroundColor Green
    }
    else {
        Write-Host "✗ Backend installation failed" -ForegroundColor Red
        Set-Location -Path ".."
        exit 1
    }
}

Set-Location -Path ".."

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installing Frontend Dependencies" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Set-Location -Path "frontend"

if (Test-Path "node_modules") {
    Write-Host "node_modules already exists. Skipping installation." -ForegroundColor Yellow
}
else {
    Write-Host "Installing frontend packages..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Frontend dependencies installed successfully" -ForegroundColor Green
    }
    else {
        Write-Host "✗ Frontend installation failed" -ForegroundColor Red
        Set-Location -Path ".."
        exit 1
    }
}

Set-Location -Path ".."

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installation Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Set up MongoDB:" -ForegroundColor White
Write-Host "   - Install MongoDB locally OR use MongoDB Atlas (cloud)" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Configure environment variables:" -ForegroundColor White
Write-Host "   - Backend: Update backend/.env with your MongoDB URI" -ForegroundColor Gray
Write-Host "   - Frontend: Update frontend/.env.local (already configured)" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Start the servers:" -ForegroundColor White
Write-Host ""
Write-Host "   Backend (in a new terminal):" -ForegroundColor Cyan
Write-Host "   cd backend" -ForegroundColor Gray
Write-Host "   npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "   Frontend (in another new terminal):" -ForegroundColor Cyan
Write-Host "   cd frontend" -ForegroundColor Gray
Write-Host "   npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Open your browser:" -ForegroundColor White
Write-Host "   http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "For detailed instructions, see QUICK_START.md" -ForegroundColor Yellow
Write-Host ""
