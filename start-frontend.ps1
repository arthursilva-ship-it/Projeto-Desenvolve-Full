# Script de inicialização do Frontend
# Use em outro PowerShell: .\start-frontend.ps1

Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  🎨 Iniciando Frontend - Angular 19           ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$frontendPath = "c:\Users\PDITA122\Downloads\projeto (1)\projeto\frontend"
Set-Location $frontendPath

Write-Host "Iniciando servidor Angular..." -ForegroundColor Green
Write-Host "📍 Frontend rodará em: http://localhost:4310" -ForegroundColor Cyan
Write-Host ""
Write-Host "⏳ Aguardando inicialização (pode levar alguns segundos)..." -ForegroundColor Yellow
Write-Host ""

npm start -- --port 4310
