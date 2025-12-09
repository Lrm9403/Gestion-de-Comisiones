# 🚀 Inicio Rápido - Sistema de Gestión de Comisiones

## ⚡ Instalación Express (5 minutos)

### Paso 1: Instalar dependencias
```bash
# En Windows:
install.bat

# En Mac/Linux:
chmod +x install.sh
./install.sh

# O manualmente:
npm install
```

### Paso 2: Configurar Supabase

1. **Crear proyecto en Supabase** (2 minutos)
   - Ve a https://supabase.com
   - Crea cuenta (gratis)
   - Click en "New Project"
   - Nombre: `comisiones-app`
   - Espera 1-2 minutos

2. **Ejecutar SQL** (1 minuto)
   - En Supabase, ve a **SQL Editor**
   - Abre `SUPABASE_SETUP.md`
   - Copia todo el script SQL (líneas 23-300)
   - Pégalo en el editor
   - Click en "Run"

3. **Crear bucket de storage** (30 segundos)
   - Ve a **Storage**
   - Click "Create bucket"
   - Nombre: `company-logos`
   - Marca como público ✅
   - Click "Create"

4. **Obtener credenciales** (30 segundos)
   - Ve a **Project Settings** → **API**
   - Copia:
     - Project URL
     - anon public key

### Paso 3: Configurar .env
```bash
# Crea archivo .env en la raíz:
VITE_SUPABASE_URL=https://tu-proyecto.supabase.co
VITE_SUPABASE_ANON_KEY=tu-clave-anon-aqui
```

### Paso 4: Ejecutar
```bash
npm run dev
```

¡Listo! Abre http://localhost:5173

---

## 📱 Primera Configuración

### 1. Registrarse
- Email: tu@email.com
- Contraseña: mínimo 6 caracteres
- Nombre completo

### 2. Crear Primera Empresa
- Menú → Empresas → Nueva Empresa
- Nombre: "Mi Empresa"
- Comisión: 10%

### 3. Crear Primer Contrato
- Menú → Contratos → Nuevo Contrato
- Número: "CT-001"
- Monto: 100000
- Comisión: 10% (se calcula auto)

### 4. Registrar Primer Pago
- Menú → Pagos → Nuevo Pago
- Contrato: CT-001
- Monto: 10000

---

## 🎯 Características Principales

✅ **Múltiples Empresas**: Crea ilimitadas empresas
✅ **Contratos**: Con cálculo automático de comisiones
✅ **Pagos**: Individuales y globales con distribución
✅ **Dashboard**: Estadísticas y gráficos en tiempo real
✅ **PWA**: Instala en PC y móvil
✅ **Offline**: Funciona sin internet
✅ **Tema Oscuro**: Automático según preferencias
✅ **Multi-Moneda**: USD, CUP, MXN, EUR, etc.

---

## 🛠️ Comandos Útiles

```bash
# Desarrollo
npm run dev

# Build producción
npm run build

# Vista previa build
npm run preview

# Type check
npm run type-check
```

---

## 📚 Documentación Completa

- **README.md**: Información técnica completa
- **SUPABASE_SETUP.md**: Guía detallada de Supabase
- **GUIA_USUARIO.md**: Manual para usuarios finales

---

## ⚠️ Solución Rápida de Problemas

**Error: "Invalid API key"**
→ Verifica tu archivo .env

**Sesión se pierde**
→ Verifica configuración de Supabase

**No se suben imágenes**
→ Verifica bucket "company-logos" sea público

**Errores TypeScript**
→ Ejecuta: `npm install`

---

## 🌐 Deploy a Producción

### Netlify (Recomendado)
```bash
npm install -g netlify-cli
netlify login
netlify deploy --prod
```

### Cloudflare Pages
1. Conecta repo en Cloudflare Pages
2. Build: `npm run build`
3. Output: `dist`

---

## 📊 Estructura de Datos

```
Usuario
 └─ Empresas
     └─ Contratos
         └─ Pagos
```

Cada usuario tiene sus propios datos aislados.

---

## 🔐 Seguridad

✅ Row Level Security habilitado
✅ Datos encriptados en tránsito
✅ Autenticación JWT
✅ HTTPS obligatorio en producción

---

## 💡 Consejos Pro

1. **Usa la búsqueda** en tablas para encontrar rápido
2. **Exporta datos** regularmente (JSON/CSV)
3. **Activa notificaciones** para alertas
4. **Usa tema auto** para mejor experiencia
5. **Instala la PWA** para acceso rápido

---

## 🎨 Personalización

La app usa Tailwind CSS. Modifica colores en:
```
tailwind.config.js
```

---

## 📱 Instalar como App

**En Android:**
Chrome → Menú → "Instalar app"

**En PC:**
Chrome → Icono de instalación en barra

---

## 🚀 ¡Comienza Ahora!

```bash
npm install
# Configura .env con tus credenciales de Supabase
npm run dev
```

**¿Necesitas ayuda?** Consulta SUPABASE_SETUP.md

---

**Versión 1.0** | Desarrollado con ❤️
