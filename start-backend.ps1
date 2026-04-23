# Script de inicialização do projeto completo
# Use: .\start-projeto.ps1

Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  🚀 Iniciando Projeto - Tarefy (Full Stack)   ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Verificar se MongoDB está rodando
Write-Host "🔍 Verificando MongoDB..." -ForegroundColor Yellow
$mongoCheck = Test-NetConnection -ComputerName 127.0.0.1 -Port 27017 -WarningAction SilentlyContinue
if ($mongoCheck.TcpTestSucceeded) {
    Write-Host "✅ MongoDB está rodando!" -ForegroundColor Green
} else {
    Write-Host "⚠️  MongoDB não detectado!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Inicie MongoDB em outro PowerShell:" -ForegroundColor Yellow
    Write-Host "  mongod" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Ou com Docker:" -ForegroundColor Yellow
    Write-Host "  docker run -d -p 27017:27017 --name mongodb mongo:latest" -ForegroundColor Gray
    Write-Host ""
    Read-Host "Pressione Enter quando MongoDB estiver iniciado"
}

Write-Host ""
Write-Host "🚀 Iniciando Backend (FastAPI)..." -ForegroundColor Cyan
Write-Host ""

$backendPath = "c:\Users\PDITA122\Downloads\projeto (1)\projeto\backend"
Set-Location $backendPath

# Ativar venv e iniciar backend
$activateScript = ".\venv\Scripts\Activate.ps1"
if (Test-Path $activateScript) {
    & $activateScript
    Write-Host "✅ Ambiente virtual ativado" -ForegroundColor Green
} else {
    Write-Host "❌ Ambiente virtual não encontrado!" -ForegroundColor Red
    Write-Host "Execute primeiro: python -m venv venv" -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "Iniciando servidor FastAPI..." -ForegroundColor Green
Write-Host "📍 Backend rodará em: http://127.0.0.1:8110" -ForegroundColor Cyan
Write-Host "📚 Documentação em: http://127.0.0.1:8110/docs" -ForegroundColor Cyan
Write-Host ""
Write-Host "⏳ Aguardando inicialização..." -ForegroundColor Yellow
Start-Sleep 2

uvicorn main:app --host 127.0.0.1 --port 8110 --reload
