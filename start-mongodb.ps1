# Script para iniciar MongoDB com Docker
# Use: .\start-mongodb.ps1

Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  🗄️  Iniciando MongoDB                        ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Verificar se Docker está instalado
$docker = Get-Command docker -ErrorAction SilentlyContinue
if (-not $docker) {
    Write-Host "❌ Docker não está instalado!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Opções:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Instale Docker Desktop em: https://www.docker.com/products/docker-desktop" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. OU instale MongoDB localmente:" -ForegroundColor Gray
    Write-Host "   Download: https://www.mongodb.com/try/download/community" -ForegroundColor Gray
    Write-Host "   Depois execute: mongod" -ForegroundColor Gray
    exit
}

Write-Host "✅ Docker encontrado!" -ForegroundColor Green
Write-Host ""

# Parar container anterior se existir
Write-Host "Parando container MongoDB anterior (se existir)..." -ForegroundColor Yellow
docker stop mongodb 2>$null
docker rm mongodb 2>$null

Write-Host ""
Write-Host "🚀 Iniciando container MongoDB..." -ForegroundColor Green
docker run -d -p 27017:27017 --name mongodb mongo:latest

Write-Host ""
Write-Host "✅ MongoDB está rodando!" -ForegroundColor Green
Write-Host "📍 Conecte em: mongodb://localhost:27017" -ForegroundColor Cyan
Write-Host ""
Write-Host "Para parar: docker stop mongodb" -ForegroundColor Gray
Write-Host "Para remover: docker rm mongodb" -ForegroundColor Gray
