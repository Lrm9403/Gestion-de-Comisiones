# 🎨 Guía de Desarrollo

## 🛠️ Comandos Principales

```bash
# Desarrollo
npm run dev              # Servidor de desarrollo en http://localhost:5173
npm run build            # Build para producción
npm run preview          # Preview del build
npm run type-check       # Verificar tipos TypeScript

# Instalación
npm install              # Instalar dependencias
./install.sh            # Script automático (Mac/Linux)
install.bat             # Script automático (Windows)
```

---

## 📁 Estructura de Carpetas

```
src/
├── components/          # Componentes reutilizables
│   └── Layout.tsx      # Layout principal con sidebar
│
├── pages/              # Páginas de la aplicación
│   ├── Login.tsx       # ✅ Completo
│   ├── Register.tsx    # ✅ Completo
│   ├── ForgotPassword.tsx # ✅ Completo
│   ├── ResetPassword.tsx  # ✅ Completo
│   ├── Dashboard.tsx   # ✅ Completo
│   ├── Companies.tsx   # ⏳ Pendiente
│   ├── Contracts.tsx   # ⏳ Pendiente
│   ├── Payments.tsx    # ⏳ Pendiente
│   ├── Profile.tsx     # ⏳ Pendiente
│   └── Settings.tsx    # ⏳ Pendiente
│
├── stores/             # Estado global con Zustand
│   ├── authStore.ts    # ✅ Autenticación
│   ├── companyStore.ts # ✅ Empresas
│   ├── contractStore.ts # ✅ Contratos
│   ├── paymentStore.ts # ✅ Pagos
│   └── settingsStore.ts # ✅ Configuración
│
├── lib/                # Librerías y utilidades
│   ├── supabase.ts     # ✅ Cliente Supabase
│   └── utils.ts        # ✅ Funciones helper
│
└── types/              # Tipos TypeScript
    └── database.ts     # ✅ Tipos de Supabase
```

---

## 🎨 Componentes y Estilos

### Clases CSS Personalizadas

```tsx
// Botones
<button className="btn-primary">Acción Principal</button>
<button className="btn-secondary">Acción Secundaria</button>
<button className="btn-danger">Eliminar</button>

// Inputs
<input className="input-field" />

// Cards
<div className="card">Contenido</div>
<div className="stat-card">Estadística</div>
```

### Colores Tailwind

```tsx
// Primary (Azul)
className="bg-primary-500 text-primary-600"

// Success (Verde)
className="bg-success-500 text-success-600"

// Warning (Naranja)
className="bg-warning-500 text-warning-600"

// Danger (Rojo)
className="bg-danger-500 text-danger-600"

// Gray
className="bg-gray-100 text-gray-900 dark:bg-gray-800 dark:text-gray-100"
```

---

## 🔧 Usando los Stores

### Auth Store

```tsx
import { useAuthStore } from '@/stores/authStore'

function MyComponent() {
  const { user, profile, signIn, signOut } = useAuthStore()
  
  const handleLogin = async () => {
    await signIn('email@example.com', 'password')
  }
  
  return <div>{profile?.full_name}</div>
}
```

### Company Store

```tsx
import { useCompanyStore } from '@/stores/companyStore'

function CompaniesPage() {
  const { companies, createCompany, activeCompany } = useCompanyStore()
  
  const handleCreate = async () => {
    await createCompany({
      user_id: user.id,
      name: 'Mi Empresa',
      default_commission: 10,
      is_active: true
    })
  }
  
  return <div>{companies.map(c => ...)}</div>
}
```

### Contract Store

```tsx
import { useContractStore } from '@/stores/contractStore'

function ContractsPage() {
  const { contracts, createContract, updateContract } = useContractStore()
  
  const handleCreate = async () => {
    await createContract({
      company_id: activeCompany.id,
      user_id: user.id,
      contract_number: 'CT-001',
      base_amount: 100000,
      commission_percentage: 10,
      commission_amount: 10000,
      supplements: 0,
      total_amount: 110000,
      pending_amount: 110000,
      status: 'active'
    })
  }
}
```

### Payment Store

```tsx
import { usePaymentStore } from '@/stores/paymentStore'

function PaymentsPage() {
  const { payments, createPayment, globalPayments } = usePaymentStore()
  
  const handlePayment = async () => {
    await createPayment({
      contract_id: contract.id,
      user_id: user.id,
      amount: 5000,
      payment_date: new Date().toISOString(),
      notes: 'Pago parcial',
      is_supplement: false
    })
  }
}
```

### Settings Store

```tsx
import { useSettingsStore } from '@/stores/settingsStore'

function SettingsPage() {
  const { settings, updateSettings, currentTheme } = useSettingsStore()
  
  const handleThemeChange = async (theme: 'light' | 'dark' | 'auto') => {
    await updateSettings({ theme })
  }
}
```

---

## 🎯 Patrones de Desarrollo

### 1. Estructura de Página Típica

```tsx
import { useState, useEffect } from 'react'
import { useAuthStore } from '@/stores/authStore'
import { Plus } from 'lucide-react'

export default function MyPage() {
  const { user } = useAuthStore()
  const [isModalOpen, setIsModalOpen] = useState(false)

  useEffect(() => {
    // Cargar datos al montar
    fetchData()
  }, [])

  return (
    <div className="space-y-6 animate-fade-in">
      {/* Header */}
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-bold">Título</h1>
          <p className="text-gray-600 dark:text-gray-400">Descripción</p>
        </div>
        <button 
          onClick={() => setIsModalOpen(true)}
          className="btn-primary"
        >
          <Plus className="w-5 h-5 mr-2" />
          Nuevo
        </button>
      </div>

      {/* Contenido */}
      <div className="card">
        {/* Tu contenido aquí */}
      </div>

      {/* Modal */}
      {isModalOpen && (
        <MyModal onClose={() => setIsModalOpen(false)} />
      )}
    </div>
  )
}
```

### 2. Modal Reutilizable

```tsx
interface ModalProps {
  isOpen: boolean
  onClose: () => void
  title: string
  children: React.ReactNode
}

export function Modal({ isOpen, onClose, title, children }: ModalProps) {
  if (!isOpen) return null

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center">
      <div 
        className="fixed inset-0 bg-black/50" 
        onClick={onClose}
      />
      <div className="card relative z-10 max-w-lg w-full animate-scale-in">
        <h2 className="text-xl font-bold mb-4">{title}</h2>
        {children}
      </div>
    </div>
  )
}
```

### 3. Tabla con Datos

```tsx
<div className="overflow-x-auto">
  <table className="w-full">
    <thead>
      <tr className="border-b dark:border-gray-700">
        <th className="text-left py-3 px-4">Nombre</th>
        <th className="text-left py-3 px-4">Email</th>
        <th className="text-right py-3 px-4">Acciones</th>
      </tr>
    </thead>
    <tbody>
      {data.map(item => (
        <tr key={item.id} className="border-b dark:border-gray-700">
          <td className="py-3 px-4">{item.name}</td>
          <td className="py-3 px-4">{item.email}</td>
          <td className="py-3 px-4 text-right">
            <button className="btn-secondary">Editar</button>
          </td>
        </tr>
      ))}
    </tbody>
  </table>
</div>
```

---

## 🔍 Debugging

### Console Logs Útiles

```tsx
// Ver estado actual de un store
console.log('Auth:', useAuthStore.getState())
console.log('Companies:', useCompanyStore.getState())

// Ver errores de Supabase
.catch(error => {
  console.error('Supabase error:', error)
  console.error('Error details:', error.message, error.details)
})
```

### React DevTools

1. Instala extensión React DevTools
2. Abre DevTools → Pestaña "Components"
3. Selecciona componente para ver props y state

### Supabase Dashboard

- Ve a tu proyecto en Supabase
- **Table Editor**: Ver datos de tablas
- **SQL Editor**: Ejecutar queries
- **Auth**: Ver usuarios registrados
- **Storage**: Ver archivos subidos
- **API Docs**: Ver endpoints disponibles

---

## 📦 Agregar Nueva Funcionalidad

### Paso 1: Crear Store (si necesario)

```tsx
// src/stores/myStore.ts
import { create } from 'zustand'

interface MyState {
  data: any[]
  loading: boolean
  fetchData: () => Promise<void>
}

export const useMyStore = create<MyState>((set) => ({
  data: [],
  loading: false,
  fetchData: async () => {
    set({ loading: true })
    // Tu lógica aquí
    set({ loading: false })
  }
}))
```

### Paso 2: Crear Página

```tsx
// src/pages/MyPage.tsx
export default function MyPage() {
  return <div>Mi nueva página</div>
}
```

### Paso 3: Agregar Ruta

```tsx
// src/App.tsx
import MyPage from './pages/MyPage'

// Dentro de <Route path="/" element={<Layout />}>
<Route path="mypage" element={<MyPage />} />
```

### Paso 4: Agregar al Menu

```tsx
// src/components/Layout.tsx
const navigation = [
  // ... rutas existentes
  { name: 'Mi Página', to: '/mypage', icon: MyIcon },
]
```

---

## 🎨 Animaciones Disponibles

```tsx
// Fade in
className="animate-fade-in"

// Slide up
className="animate-slide-up"

// Slide down
className="animate-slide-down"

// Scale in
className="animate-scale-in"

// Con delay
className="animate-fade-in"
style={{ animationDelay: '0.1s' }}
```

---

## 🌐 Variables de Entorno

```env
# .env
VITE_SUPABASE_URL=https://xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

Acceso en código:
```tsx
const url = import.meta.env.VITE_SUPABASE_URL
const key = import.meta.env.VITE_SUPABASE_ANON_KEY
```

---

## 🚨 Errores Comunes y Soluciones

### Error: "Cannot find module '@/...'

**Solución**: Verifica que el path alias esté en `tsconfig.json`:
```json
{
  "compilerOptions": {
    "paths": {
      "@/*": ["src/*"]
    }
  }
}
```

### Error: "Supabase client is not defined"

**Solución**: Verifica tu archivo `.env` y reinicia el servidor

### Página en blanco

**Solución**: Abre la consola del navegador (F12) para ver errores

---

## 📚 Recursos Adicionales

- [React Docs](https://react.dev)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Supabase Docs](https://supabase.com/docs)
- [Zustand Docs](https://github.com/pmndrs/zustand)
- [React Router](https://reactrouter.com)

---

**Happy Coding! 🚀**
