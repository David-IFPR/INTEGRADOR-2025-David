#!/usr/bin/env pwsh
# Script para rodar DevQuiz localmente - Windows PowerShell

Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "  DEVQUIZ - Inicializador Local" -ForegroundColor Green
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# Detectar caminho do projeto
$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not (Test-Path "$projectPath\backend\manage.py")) {
    Write-Host "Erro: Nao consegui encontrar o projeto. Certifique-se que este script esta na raiz do projeto." -ForegroundColor Red
    exit 1
}

Write-Host "📁 Caminho do projeto: $projectPath" -ForegroundColor Yellow
Write-Host ""

# ============================================
# PASSO 1: Iniciar Backend (Django)
# ============================================
Write-Host "1️⃣  Iniciando Backend (Django)..." -ForegroundColor Cyan

$backendPath = "$projectPath\backend"
$venvPath = "$backendPath\.venv"

# Verificar se virtualenv existe, senão criar
if (-not (Test-Path $venvPath)) {
    Write-Host "   Criando virtualenv..." -ForegroundColor Yellow
    Set-Location $backendPath
    python -m venv .venv
    if ($LASTEXITCODE -ne 0) {
        Write-Host "   ❌ Erro ao criar virtualenv. Certifique-se que Python 3.10+ está instalado." -ForegroundColor Red
        exit 1
    }
}

# Ativar virtualenv e instalar dependências
Write-Host "   Ativando virtualenv e instalando dependências..." -ForegroundColor Yellow
. "$venvPath\Scripts\Activate.ps1"
python -m pip install --upgrade pip -q
pip install -r requirements.txt -q 2>&1 | Where-Object { $_ -notmatch "WARNING|Requirement already satisfied" }

# Aplicar migrations
Write-Host "   Aplicando migrations..." -ForegroundColor Yellow
python manage.py migrate --noinput -q

# Iniciar Django em background
Write-Host "   🟢 Backend iniciado em background..." -ForegroundColor Green
Start-Process -FilePath python -ArgumentList "manage.py", "runserver", "127.0.0.1:8000" -NoNewWindow -WindowStyle Hidden
Start-Sleep -Seconds 3

Write-Host "   ✅ Backend em http://localhost:8000" -ForegroundColor Green
Write-Host ""

# ============================================
# PASSO 2: Iniciar Frontend (Build + Serve)
# ============================================
Write-Host "2️⃣  Iniciando Frontend (React/Vite)..." -ForegroundColor Cyan

$frontendPath = "$projectPath\frontend"
Set-Location $frontendPath

# Instalar dependências do npm se não existir node_modules
if (-not (Test-Path "$frontendPath\node_modules")) {
    Write-Host "   Instalando npm dependencies..." -ForegroundColor Yellow
    npm install -q 2>&1 | Where-Object { $_ -notmatch "npm warn" }
}

# Build do frontend
Write-Host "   Compilando frontend (pode demorar 10-30 segundos)..." -ForegroundColor Yellow
npm run build -q 2>&1 | Where-Object { $_ -notmatch "npm warn" }

if ($LASTEXITCODE -ne 0) {
    Write-Host "   ❌ Erro ao compilar frontend." -ForegroundColor Red
    exit 1
}

# Iniciar http-server em background
Write-Host "   🟢 Frontend iniciado em background..." -ForegroundColor Green
Set-Location "$frontendPath\dist"
Start-Process -FilePath npx -ArgumentList "http-server", "-p", "5173", "-c-1" -NoNewWindow -WindowStyle Hidden
Start-Sleep -Seconds 2

Write-Host "   ✅ Frontend em http://localhost:5173" -ForegroundColor Green
Write-Host ""

# ============================================
# PASSO 3: Abrir Navegador
# ============================================
Write-Host "3️⃣  Abrindo navegador..." -ForegroundColor Cyan
Write-Host ""

Start-Sleep -Seconds 1
Start-Process "http://localhost:5173"

Write-Host ""
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "  ✅ TUDO PRONTO! " -ForegroundColor Green
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🌐 Frontend: http://localhost:5173" -ForegroundColor Green
Write-Host "🔧 Backend:  http://localhost:8000" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Próximos passos:" -ForegroundColor Yellow
Write-Host "   1. O navegador deve abrir automaticamente"
Write-Host "   2. Faça login ou cadastro"
Write-Host "   3. Vá para 'Quizzes' e faça um teste"
Write-Host "   4. Veja o resultado (a correção foi implementada!)"
Write-Host ""
Write-Host "❌ Para parar os servidores:" -ForegroundColor Yellow
Write-Host "   Feche as janelas do Python e Node"
Write-Host "   ou use: Get-Process python,node | Stop-Process -Force"
Write-Host ""
Write-Host "===========================================" -ForegroundColor Cyan
