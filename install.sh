#!/bin/bash

echo "🚀 Instalando Sistema de Gestión de Comisiones..."
echo ""

# Verificar Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no está instalado. Por favor instala Node.js 18+ desde https://nodejs.org"
    exit 1
fi

echo "✅ Node.js detectado: $(node -v)"
echo ""

# Verificar npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm no está instalado"
    exit 1
fi

echo "✅ npm detectado: $(npm -v)"
echo ""

# Instalar dependencias
echo "📦 Instalando dependencias..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Error al instalar dependencias"
    exit 1
fi

echo ""
echo "✅ Dependencias instaladas correctamente"
echo ""

# Verificar archivo .env
if [ ! -f ".env" ]; then
    echo "⚠️  Archivo .env no encontrado"
    echo "📝 Creando .env desde .env.example..."
    cp .env.example .env
    echo ""
    echo "⚠️  IMPORTANTE: Edita el archivo .env con tus credenciales de Supabase"
    echo "   1. Abre .env en tu editor"
    echo "   2. Reemplaza 'your_supabase_url_here' con tu URL de Supabase"
    echo "   3. Reemplaza 'your_supabase_anon_key_here' con tu clave anon"
    echo ""
    echo "   Consulta SUPABASE_SETUP.md para más detalles"
    echo ""
else
    echo "✅ Archivo .env encontrado"
fi

echo ""
echo "🎉 ¡Instalación completada!"
echo ""
echo "📚 Próximos pasos:"
echo "   1. Configura Supabase siguiendo SUPABASE_SETUP.md"
echo "   2. Edita el archivo .env con tus credenciales"
echo "   3. Ejecuta: npm run dev"
echo ""
echo "📖 Documentación disponible:"
echo "   - README.md: Información general del proyecto"
echo "   - SUPABASE_SETUP.md: Guía de configuración de Supabase"
echo "   - GUIA_USUARIO.md: Guía para usuarios finales"
echo ""
