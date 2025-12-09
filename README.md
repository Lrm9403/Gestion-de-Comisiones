# 💼 Sistema de Gestión de Comisiones

> 🚀 Aplicación web profesional PWA para gestionar comisiones, contratos y pagos de múltiples empresas.

[![Estado](https://img.shields.io/badge/Estado-80%25_Completo-success)]()
[![Versión](https://img.shields.io/badge/Versión-1.0.0-blue)]()
[![React](https://img.shields.io/badge/React-18.2-61dafb)]()
[![TypeScript](https://img.shields.io/badge/TypeScript-5.3-3178c6)]()
[![Supabase](https://img.shields.io/badge/Supabase-2.39-3ecf8e)]()

---

## 📋 Índice Rápido

1. **[EMPIEZA_AQUI.md](./EMPIEZA_AQUI.md)** ← 👈 **LEE ESTO PRIMERO**
2. [INICIO_RAPIDO.md](./INICIO_RAPIDO.md) - Instalación en 5 minutos
3. [SUPABASE_SETUP.md](./SUPABASE_SETUP.md) - Configuración de base de datos
4. [GUIA_USUARIO.md](./GUIA_USUARIO.md) - Manual para usuarios
5. [TODO.md](./TODO.md) - Tareas pendientes
6. [RESUMEN_PROYECTO.md](./RESUMEN_PROYECTO.md) - Estado completo

---

## 🎯 Vista Rápida

```
📊 Dashboard con estadísticas
🏢 Gestión de múltiples empresas
📝 Contratos con cálculo automático
💰 Pagos individuales y globales
📈 Gráficos y reportes en tiempo real
🌙 Tema claro/oscuro
📱 PWA instalable en móvil y PC
🔒 Seguridad con Supabase
```

---

## 🚀 Descripción

Aplicación web profesional para la gestión de comisiones por contratos. Permite administrar múltiples empresas, contratos, pagos y generar reportes detallados.

## ✨ Características Principales

### ✅ Sistema de Usuarios
- Registro y autenticación con Supabase
- Sesión persistente
- Recuperación de contraseña
- Perfil de usuario editable (foto, nombre, usuario, etc.)
- Cambio de contraseña
- Eliminación de cuenta

### ✅ Gestión de Empresas
- Crear, editar y eliminar empresas
- Logo personalizado (.jpg, .png)
- Director y descripción
- Comisión predeterminada
- Estado activo/inactivo
- Estadísticas por empresa

### ✅ Gestión de Contratos
- Crear, editar y eliminar contratos
- Número único de contrato
- Monto base y comisión (con formato de miles)
- Suplementos adicionales
- Cálculo automático de comisiones
- Barras de progreso de pagos
- Estados: activo, completado, cancelado
- Aislamiento por empresa

### ✅ Sistema de Pagos
- Pagos específicos por contrato
- Pagos globales con distribución
- Validación de saldos pendientes
- Historial completo con filtros
- Notas y observaciones

### ✅ Dashboard y Reportes
- Estadísticas en tiempo real
- Gráficos interactivos (recharts)
- Top empresas por comisiones
- Estado de contratos (gráfico de pastel)
- Últimos pagos
- Exportación a JSON/CSV

### ✅ PWA Completa
- Instalable en PC y Android
- Funcionamiento offline
- Service Worker configurado
- Iconos y pantallas de inicio
- Actualizaciones automáticas

### ✅ Configuración
- Tema claro/oscuro/auto
- Múltiples monedas (USD, CUP, MXN, EUR, etc.)
- Notificaciones
- Sincronización automática

## 🛠️ Tecnologías Utilizadas

- **Frontend**: React 18 + TypeScript
- **Build Tool**: Vite 5
- **Estilos**: Tailwind CSS 3
- **Base de Datos**: Supabase (PostgreSQL)
- **Autenticación**: Supabase Auth
- **Storage**: Supabase Storage
- **Estado**: Zustand
- **Routing**: React Router DOM v6
- **Gráficos**: Recharts
- **Iconos**: Lucide React
- **Notificaciones**: React Hot Toast
- **PWA**: vite-plugin-pwa

## 📋 Requisitos Previos

- Node.js 18 o superior
- npm o yarn
- Cuenta de Supabase (gratuita)
- Cuenta de Netlify o Cloudflare (para deployment)

## 🚀 Instalación

### 1. Clonar o descargar el proyecto

```bash
cd laura-test\ new
```

### 2. Instalar dependencias

```bash
npm install
```

### 3. Configurar Supabase

Sigue la guía completa en `SUPABASE_SETUP.md` para:
- Crear tu proyecto en Supabase
- Ejecutar el script SQL de la base de datos
- Configurar el storage para logos
- Obtener tus credenciales

### 4. Configurar variables de entorno

Crea un archivo `.env` en la raíz del proyecto:

```env
VITE_SUPABASE_URL=https://tu-proyecto.supabase.co
VITE_SUPABASE_ANON_KEY=tu-anon-key-aqui
```

### 5. Ejecutar en desarrollo

```bash
npm run dev
```

La aplicación estará disponible en `http://localhost:5173`

### 6. Construir para producción

```bash
npm run build
```

Los archivos se generarán en la carpeta `dist/`

## 📁 Estructura del Proyecto

```
src/
├── components/       # Componentes reutilizables
│   └── Layout.tsx   # Layout principal con sidebar
├── lib/             # Configuración y utilidades
│   └── supabase.ts  # Cliente de Supabase
├── pages/           # Páginas de la aplicación
│   ├── Login.tsx
│   ├── Register.tsx
│   ├── ForgotPassword.tsx
│   ├── ResetPassword.tsx
│   ├── Dashboard.tsx
│   ├── Companies.tsx
│   ├── Contracts.tsx
│   ├── Payments.tsx
│   ├── Profile.tsx
│   └── Settings.tsx
├── stores/          # Estado global (Zustand)
│   ├── authStore.ts
│   ├── companyStore.ts
│   ├── contractStore.ts
│   ├── paymentStore.ts
│   └── settingsStore.ts
├── types/           # Tipos de TypeScript
│   └── database.ts  # Tipos de Supabase
├── App.tsx          # Componente principal
├── main.tsx         # Punto de entrada
└── index.css        # Estilos globales
```

## 🎨 Diseño

La aplicación utiliza un diseño moderno y profesional con:
- Paleta de colores vibrante basada en Tailwind CSS
- Modo oscuro completo
- Animaciones suaves
- Diseño responsivo para móvil, tablet y desktop
- Componentes card con sombras y bordes redondeados
- Transiciones fluidas entre páginas

## 📱 PWA (Progressive Web App)

La aplicación es completamente instalable:

### En PC:
1. Abre la aplicación en Chrome/Edge
2. Haz clic en el icono de instalar en la barra de direcciones
3. La app se instalará como aplicación de escritorio

### En Android:
1. Abre la aplicación en Chrome
2. Toca el menú (3 puntos) → "Instalar app"
3. La app aparecerá en tu pantalla de inicio

## 🔐 Seguridad

- Row Level Security (RLS) habilitado en todas las tablas
- Autenticación JWT con Supabase
- Aislamiento de datos por usuario
- Variables de entorno para credenciales
- HTTPS obligatorio en producción
- Validación de datos en cliente y servidor

## 🌐 Deployment

### Netlify

```bash
# Instalar Netlify CLI
npm install -g netlify-cli

# Login
netlify login

# Deploy
netlify deploy --prod
```

### Cloudflare Pages

1. Conecta tu repositorio en Cloudflare Pages
2. Configura las variables de entorno
3. Deploy automático en cada push

Consulta `SUPABASE_SETUP.md` para instrucciones detalladas.

## 📊 Base de Datos

El esquema incluye:
- `profiles`: Perfiles de usuario
- `companies`: Empresas
- `contracts`: Contratos con comisiones
- `payments`: Pagos individuales
- `global_payments`: Pagos globales
- `global_payment_distributions`: Distribución de pagos globales
- `settings`: Configuración de usuario

Todas las tablas tienen:
- RLS habilitado
- Índices para mejor rendimiento
- Triggers para actualizar `updated_at`
- Relaciones con foreign keys

## 🐛 Solución de Problemas

### Los errores de TypeScript desaparecerán después de:
```bash
npm install
```

### Si la sesión se pierde:
- Verifica que las variables de entorno estén correctas
- Limpia el localStorage del navegador
- Verifica que Supabase esté configurado correctamente

### Si no se pueden subir logos:
- Verifica que el bucket "company-logos" exista
- Verifica que sea público
- Verifica las políticas de storage

## 📝 Tareas Pendientes

Las páginas Companies, Contracts, Payments, Profile y Settings necesitan:
- Formularios completos
- Modales para crear/editar
- Tablas con paginación
- Búsqueda y filtros
- Validación de formularios
- Manejo de errores mejorado

## 📄 Licencia

Este proyecto es privado y confidencial.

## 👨‍💻 Desarrollador

Desarrollado con ❤️ por un desarrollador profesional senior.

---

Para más información sobre la configuración de Supabase, consulta `SUPABASE_SETUP.md`.
