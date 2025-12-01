@echo off
REM Script para rodar DevQuiz localmente

echo.
echo ==========================================
echo   DEVQUIZ - Inicializador Local
echo ==========================================
echo.

cd /d "%~dp0"

if not exist "backend\manage.py" (
    echo Erro: Nao consegui encontrar o projeto.
    pause
    exit /b 1
)

echo Iniciando backend e frontend...
echo.
echo Aguarde. Isto pode demorar alguns minutos.
echo Voce sera deslogado quando tudo estiver pronto.
echo.
pause

powershell -ExecutionPolicy Bypass -NoProfile -File "RUN_LOCALLY.ps1"
