@echo off
echo ========================================
echo      MKT2 LOCAL - EXECUTAR APLICATIVO
echo ========================================
echo.

:: Verificar se Node.js esta instalado
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js nao encontrado!
    echo Execute install.bat primeiro
    pause
    exit /b 1
)

:: Verificar se node_modules existe
if not exist "node_modules" (
    echo ❌ Dependencias nao instaladas!
    echo Execute install.bat primeiro
    pause
    exit /b 1
)

:: Verificar se .env existe
if not exist ".env" (
    echo ❌ Arquivo .env nao encontrado!
    echo Execute install.bat primeiro
    pause
    exit /b 1
)

:: Criar estrutura de pastas se nao existir
if not exist "database" mkdir database
if not exist "uploads" mkdir uploads
if not exist "logs" mkdir logs
if not exist "sessions" mkdir sessions

:: Limpar processos anteriores (se existirem)
echo 🧹 Limpando processos anteriores...
taskkill /f /im node.exe >nul 2>&1
timeout /t 2 >nul

echo.
echo 🚀 Iniciando MKT2 Local...
echo.
echo 📊 Dashboard: http://localhost:3000
echo 🔧 API Server: http://localhost:3001
echo 📝 Logs: logs/app.log
echo.

:: Iniciar o servidor backend em background
echo ⚡ Iniciando servidor backend...
start /b cmd /c "npm run server > logs/server.log 2>&1"

:: Aguardar o backend inicializar
echo ⏳ Aguardando backend inicializar...
timeout /t 5 >nul

:: Verificar se o backend esta rodando
curl -s http://localhost:3001/health >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Backend ainda inicializando...
    timeout /t 5 >nul
)

:: Iniciar o frontend em background
echo ⚡ Iniciando frontend...
start /b cmd /c "npm run dev > logs/frontend.log 2>&1"

:: Aguardar o frontend inicializar
echo ⏳ Aguardando frontend inicializar...
timeout /t 8 >nul

:: Abrir o navegador
echo 🌐 Abrindo navegador...
start http://localhost:3000

echo.
echo ========================================
echo    ✅ MKT2 LOCAL EXECUTANDO!
echo ========================================
echo.
echo 📊 Dashboard: http://localhost:3000
echo 🔧 API: http://localhost:3001
echo 📝 Logs em tempo real: logs/app.log
echo.
echo 💡 DICAS:
echo - Use Ctrl+C para parar os servidores
echo - Monitore logs/app.log para debug
echo - Configure APIs no arquivo .env
echo.
echo ⚠️  Para parar completamente:
echo    1. Feche esta janela
echo    2. Execute: taskkill /f /im node.exe
echo.

:: Monitorar logs em tempo real
echo 📊 Monitorando logs (Ctrl+C para sair)...
echo.
if exist "logs/app.log" (
    powershell -Command "Get-Content logs/app.log -Wait -Tail 10"
) else (
    echo Aguardando logs...
    timeout /t 3 >nul
    if exist "logs/app.log" (
        powershell -Command "Get-Content logs/app.log -Wait -Tail 10"
    ) else (
        echo ⚠️  Logs ainda nao disponiveis
        echo Verifique logs/server.log e logs/frontend.log
        pause
    )
)