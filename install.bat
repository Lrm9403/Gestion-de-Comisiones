@echo off
echo 🚀 Instalando Sistema de Gestión de Comisiones...
echo.

REM Verificar Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js no está instalado. Por favor instala Node.js 18+ desde https://nodejs.org
    pause
    exit /b 1
)

echo ✅ Node.js detectado
node -v
echo.

REM Verificar npm
where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ npm no está instalado
    pause
    exit /b 1
)

echo ✅ npm detectado
npm -v
echo.

REM Instalar dependencias
echo 📦 Instalando dependencias...
call npm install

if %errorlevel% neq 0 (
    echo ❌ Error al instalar dependencias
    pause
    exit /b 1
)

echo.
echo ✅ Dependencias instaladas correctamente
echo.

REM Verificar archivo .env
if not exist ".env" (
    echo ⚠️  Archivo .env no encontrado
    echo 📝 Creando .env desde .env.example...
    copy .env.example .env
    echo.
    echo ⚠️  IMPORTANTE: Edita el archivo .env con tus credenciales de Supabase
    echo    1. Abre .env en tu editor
    echo    2. Reemplaza 'your_supabase_url_here' con tu URL de Supabase
    echo    3. Reemplaza 'your_supabase_anon_key_here' con tu clave anon
    echo.
    echo    Consulta SUPABASE_SETUP.md para más detalles
    echo.
) else (
    echo ✅ Archivo .env encontrado
)

echo.
echo 🎉 ¡Instalación completada!
echo.
echo 📚 Próximos pasos:
echo    1. Configura Supabase siguiendo SUPABASE_SETUP.md
echo    2. Edita el archivo .env con tus credenciales
echo    3. Ejecuta: npm run dev
echo.
echo 📖 Documentación disponible:
echo    - README.md: Información general del proyecto
echo    - SUPABASE_SETUP.md: Guía de configuración de Supabase
echo    - GUIA_USUARIO.md: Guía para usuarios finales
echo.
pause
