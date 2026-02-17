@echo off
REM ========================================
REM  DESPLIEGUE AUTOMATICO A RAILWAY
REM  WhatsApp SAAS
REM ========================================

echo.
echo ========================================
echo   🚀 DESPLEGANDO A RAILWAY
echo ========================================
echo.

REM Verificar Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js no está instalado
    echo Descárgalo desde: https://nodejs.org
    pause
    exit /b 1
)

echo ✅ Node.js detectado

REM Verificar Railway CLI
where railway >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️ Railway CLI no instalado
    echo Instalando...
    npm install -g @railway/cli
)

echo ✅ Railway CLI detectado

echo.
echo ----------------------------------------
echo   Paso 1: Login en Railway
echo ----------------------------------------
call railway login

echo.
echo ----------------------------------------
echo   Paso 2: Iniciar proyecto
echo ----------------------------------------
call railway init

echo.
echo ----------------------------------------
echo   Paso 3: Configurar variables
echo ----------------------------------------
echo Ingresa tus variables de entorno:

set /p SUPABASE_URL="SUPABASE_URL: "
set /p SUPABASE_KEY="SUPABASE_SERVICE_ROLE_KEY: "
set /p OPENAI_API_KEY="OPENAI_API_KEY (opcional): "

call railway variables set SUPABASE_URL=%SUPABASE_URL%
call railway variables set SUPABASE_SERVICE_ROLE_KEY=%SUPABASE_KEY%
if not "%OPENAI_API_KEY%"=="" (
    call railway variables set OPENAI_API_KEY=%OPENAI_API_KEY%
)
call railway variables set NODE_ENV=production
call railway variables set PORT=3000

echo.
echo ----------------------------------------
echo   Paso 4: Desplegando...
echo ----------------------------------------
call railway up

echo.
echo ----------------------------------------
echo   Paso 5: Obteniendo URL
echo ----------------------------------------
call railway domain

echo.
echo ========================================
echo   ✅ DESPLIEGUE COMPLETADO
echo ========================================
echo.
echo Próximos pasos:
echo 1. Ve a tu dashboard de Railway
echo 2. Configura el dominio personalizado
echo 3. Escanea el QR en: TU_URL/qr-final
echo.

pause
