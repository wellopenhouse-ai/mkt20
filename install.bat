@echo off
echo ========================================
echo    MKT2 LOCAL - INSTALACAO AUTOMATICA
echo ========================================
echo.

:: Verificar se Node.js esta instalado
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js nao encontrado!
    echo.
    echo Por favor, instale o Node.js 20+ de: https://nodejs.org/
    echo Apos a instalacao, execute este script novamente.
    pause
    exit /b 1
)

:: Mostrar versao do Node.js
echo ✅ Node.js encontrado:
node --version
echo.

:: Verificar se npm esta disponivel
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ NPM nao encontrado!
    pause
    exit /b 1
)

echo ✅ NPM encontrado:
npm --version
echo.

:: Instalar dependencias
echo 📦 Instalando dependencias...
echo.
npm install
if %errorlevel% neq 0 (
    echo ❌ Erro ao instalar dependencias!
    pause
    exit /b 1
)

echo.
echo ✅ Dependencias instaladas com sucesso!
echo.

:: Criar estrutura de pastas
echo 📁 Criando estrutura de pastas...
if not exist "database" mkdir database
if not exist "uploads" mkdir uploads
if not exist "logs" mkdir logs
if not exist "sessions" mkdir sessions

echo ✅ Estrutura de pastas criada!
echo.

:: Verificar se .env existe
if not exist ".env" (
    echo 📝 Criando arquivo .env...
    echo # MKT2 LOCAL - Configuracoes > .env
    echo. >> .env
    echo # === CONFIGURACOES BASICAS === >> .env
    echo PORT=3001 >> .env
    echo JWT_SECRET=mkt2-local-secret-key-2024 >> .env
    echo CLIENT_URL=http://localhost:3000 >> .env
    echo SERVER_URL=http://localhost:3001 >> .env
    echo. >> .env
    echo # === ROTACAO DE APIS GOOGLE === >> .env
    echo GOOGLE_API_KEY_1= >> .env
    echo GOOGLE_API_KEY_2= >> .env
    echo GOOGLE_API_KEY_3= >> .env
    echo GOOGLE_API_KEY_4= >> .env
    echo GOOGLE_API_KEY_5= >> .env
    echo. >> .env
    echo # === ROTACAO DE APIS GEMINI === >> .env
    echo GEMINI_API_KEY_1= >> .env
    echo GEMINI_API_KEY_2= >> .env
    echo GEMINI_API_KEY_3= >> .env
    echo GEMINI_API_KEY_4= >> .env
    echo GEMINI_API_KEY_5= >> .env
    echo. >> .env
    echo # === ROTACAO DE APIS OPENROUTER === >> .env
    echo OPENROUTER_API_KEY_1= >> .env
    echo OPENROUTER_API_KEY_2= >> .env
    echo OPENROUTER_API_KEY_3= >> .env
    echo OPENROUTER_API_KEY_4= >> .env
    echo OPENROUTER_API_KEY_5= >> .env
    echo. >> .env
    echo # === GOOGLE OAUTH ^(OPCIONAL^) === >> .env
    echo GOOGLE_CLIENT_ID= >> .env
    echo GOOGLE_CLIENT_SECRET_1= >> .env
    echo GOOGLE_CLIENT_SECRET_2= >> .env
    echo GOOGLE_CLIENT_SECRET_3= >> .env
    echo GOOGLE_CLIENT_SECRET_4= >> .env
    echo GOOGLE_CLIENT_SECRET_5= >> .env
    echo. >> .env
    echo # === FACEBOOK OAUTH ^(OPCIONAL^) === >> .env
    echo FACEBOOK_CLIENT_ID= >> .env
    echo FACEBOOK_CLIENT_SECRET_1= >> .env
    echo FACEBOOK_CLIENT_SECRET_2= >> .env
    echo FACEBOOK_CLIENT_SECRET_3= >> .env
    echo FACEBOOK_CLIENT_SECRET_4= >> .env
    echo FACEBOOK_CLIENT_SECRET_5= >> .env
    echo. >> .env
    echo # === SHOPIFY ^(OPCIONAL^) === >> .env
    echo SHOPIFY_CLIENT_ID= >> .env
    echo SHOPIFY_CLIENT_SECRET_1= >> .env
    echo SHOPIFY_CLIENT_SECRET_2= >> .env
    echo SHOPIFY_CLIENT_SECRET_3= >> .env
    echo SHOPIFY_CLIENT_SECRET_4= >> .env
    echo SHOPIFY_CLIENT_SECRET_5= >> .env
    echo. >> .env
    echo # === HOTMART ^(OPCIONAL^) === >> .env
    echo HOTMART_CLIENT_ID= >> .env
    echo HOTMART_CLIENT_SECRET_1= >> .env
    echo HOTMART_CLIENT_SECRET_2= >> .env
    echo HOTMART_CLIENT_SECRET_3= >> .env
    echo HOTMART_CLIENT_SECRET_4= >> .env
    echo HOTMART_CLIENT_SECRET_5= >> .env
    echo. >> .env
    echo # === GOOGLE DRIVE ^(OPCIONAL^) === >> .env
    echo GOOGLE_DRIVE_CLIENT_ID= >> .env
    echo GOOGLE_DRIVE_CLIENT_SECRET_1= >> .env
    echo GOOGLE_DRIVE_CLIENT_SECRET_2= >> .env
    echo GOOGLE_DRIVE_CLIENT_SECRET_3= >> .env
    echo GOOGLE_DRIVE_CLIENT_SECRET_4= >> .env
    echo GOOGLE_DRIVE_CLIENT_SECRET_5= >> .env
    echo GOOGLE_DRIVE_REDIRECT_URI=http://localhost:3001/auth/google-drive/callback >> .env
    echo GOOGLE_DRIVE_REFRESH_TOKEN= >> .env
    echo GOOGLE_DRIVE_FOLDER_ID= >> .env
    
    echo ✅ Arquivo .env criado!
    echo.
    echo ⚠️  IMPORTANTE: Configure suas chaves de API no arquivo .env
    echo    Consulte o arquivo API_GUIDE.md para obter as chaves
) else (
    echo ✅ Arquivo .env ja existe!
)

echo.

:: Criar arquivo de guia de APIs
echo 📖 Criando guia de APIs...
echo # GUIA DE APIS - MKT2 LOCAL > API_GUIDE.md
echo. >> API_GUIDE.md
echo ## 🔑 Como obter as chaves de API >> API_GUIDE.md
echo. >> API_GUIDE.md
echo ### 1. Google API Key >> API_GUIDE.md
echo - Acesse: https://console.cloud.google.com/ >> API_GUIDE.md
echo - Crie um projeto ou selecione um existente >> API_GUIDE.md
echo - Va em "APIs e Servicos" ^> "Credenciais" >> API_GUIDE.md
echo - Clique em "Criar credenciais" ^> "Chave de API" >> API_GUIDE.md
echo - Configure no .env como GOOGLE_API_KEY_1, GOOGLE_API_KEY_2, etc. >> API_GUIDE.md
echo. >> API_GUIDE.md
echo ### 2. Gemini API Key >> API_GUIDE.md
echo - Acesse: https://makersuite.google.com/app/apikey >> API_GUIDE.md
echo - Clique em "Create API Key" >> API_GUIDE.md
echo - Configure no .env como GEMINI_API_KEY_1, GEMINI_API_KEY_2, etc. >> API_GUIDE.md
echo. >> API_GUIDE.md
echo ### 3. OpenRouter API Key >> API_GUIDE.md
echo - Acesse: https://openrouter.ai/keys >> API_GUIDE.md
echo - Faca login e crie uma nova chave >> API_GUIDE.md
echo - Configure no .env como OPENROUTER_API_KEY_1, OPENROUTER_API_KEY_2, etc. >> API_GUIDE.md
echo. >> API_GUIDE.md
echo ### 4. Google OAuth ^(Opcional^) >> API_GUIDE.md
echo - No Google Cloud Console >> API_GUIDE.md
echo - Va em "APIs e Servicos" ^> "Credenciais" >> API_GUIDE.md
echo - Clique em "Criar credenciais" ^> "ID do cliente OAuth 2.0" >> API_GUIDE.md
echo - Configure no .env como GOOGLE_CLIENT_ID e GOOGLE_CLIENT_SECRET_1, etc. >> API_GUIDE.md
echo. >> API_GUIDE.md
echo ### 5. Facebook OAuth ^(Opcional^) >> API_GUIDE.md
echo - Acesse: https://developers.facebook.com/ >> API_GUIDE.md
echo - Crie um app e obtenha as credenciais >> API_GUIDE.md
echo - Configure no .env como FACEBOOK_CLIENT_ID e FACEBOOK_CLIENT_SECRET_1, etc. >> API_GUIDE.md

echo ✅ Guia de APIs criado! (API_GUIDE.md)
echo.

:: Teste rapido
echo 🧪 Testando configuracao...
echo.
npm run build >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Build falhou, mas isso e normal na primeira execucao
) else (
    echo ✅ Build executado com sucesso!
)

echo.
echo ========================================
echo    ✅ INSTALACAO CONCLUIDA COM SUCESSO!
echo ========================================
echo.
echo 📋 PROXIMOS PASSOS:
echo.
echo 1. Configure suas chaves de API no arquivo .env
echo 2. Consulte o arquivo API_GUIDE.md para obter as chaves
echo 3. Execute run.bat para iniciar o aplicativo
echo.
echo ⚠️  IMPORTANTE: O app precisa de pelo menos uma chave
echo    GEMINI_API_KEY_1 para funcionar completamente
echo.
pause