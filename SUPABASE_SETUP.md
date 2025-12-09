# Documentación de Configuración de Supabase

## Requisitos Previos
- Cuenta de Supabase (https://supabase.com)
- Node.js 18+ instalado
- Cuenta de Netlify o Cloudflare para deployment

## Paso 1: Crear Proyecto en Supabase

1. Ve a https://supabase.com y crea una cuenta o inicia sesión
2. Haz clic en "New Project"
3. Completa los datos:
   - **Project Name**: comisiones-app (o el nombre que prefieras)
   - **Database Password**: Genera una contraseña segura y guárdala
   - **Region**: Selecciona la más cercana a tu ubicación
4. Haz clic en "Create new project" y espera 1-2 minutos

## Paso 2: Configurar la Base de Datos

### 2.1 Ejecutar el Script SQL

1. En el panel de Supabase, ve a **SQL Editor** (icono de datos en el menú lateral)
2. Haz clic en "+ New query"
3. Copia y pega el siguiente script SQL completo:

```sql
-- Tabla profiles
CREATE TABLE profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name TEXT,
  phone TEXT,
  address TEXT,
  avatar_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla companies
CREATE TABLE companies (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  logo_url TEXT,
  contact_email TEXT,
  contact_phone TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla contracts
CREATE TABLE contracts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  company_id UUID NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
  contract_number TEXT NOT NULL,
  description TEXT,
  total_amount DECIMAL(15,2) NOT NULL,
  commission_percentage DECIMAL(5,2) NOT NULL,
  commission_amount DECIMAL(15,2) NOT NULL,
  paid_amount DECIMAL(15,2) DEFAULT 0,
  pending_amount DECIMAL(15,2) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'completed', 'cancelled')),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla payments
CREATE TABLE payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  contract_id UUID NOT NULL REFERENCES contracts(id) ON DELETE CASCADE,
  amount DECIMAL(15,2) NOT NULL,
  payment_date DATE NOT NULL,
  payment_method TEXT NOT NULL CHECK (payment_method IN ('bank_transfer', 'cash', 'check', 'other')),
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla global_payments
CREATE TABLE global_payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  total_amount DECIMAL(15,2) NOT NULL,
  payment_date DATE NOT NULL,
  description TEXT,
  payment_method TEXT NOT NULL CHECK (payment_method IN ('bank_transfer', 'cash', 'check', 'other')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla global_payment_distributions
CREATE TABLE global_payment_distributions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  global_payment_id UUID NOT NULL REFERENCES global_payments(id) ON DELETE CASCADE,
  contract_id UUID NOT NULL REFERENCES contracts(id) ON DELETE CASCADE,
  amount DECIMAL(15,2) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla settings
CREATE TABLE settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL UNIQUE REFERENCES auth.users(id) ON DELETE CASCADE,
  theme TEXT DEFAULT 'light' CHECK (theme IN ('light', 'dark', 'system')),
  language TEXT DEFAULT 'es',
  currency TEXT DEFAULT 'EUR',
  notifications_enabled BOOLEAN DEFAULT true,
  email_notifications BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices
CREATE INDEX idx_companies_user_id ON companies(user_id);
CREATE INDEX idx_contracts_user_id ON contracts(user_id);
CREATE INDEX idx_contracts_company_id ON contracts(company_id);
CREATE INDEX idx_payments_user_id ON payments(user_id);
CREATE INDEX idx_payments_contract_id ON payments(contract_id);
CREATE INDEX idx_global_payments_user_id ON global_payments(user_id);
CREATE INDEX idx_global_payment_distributions_global_payment_id ON global_payment_distributions(global_payment_id);
CREATE INDEX idx_global_payment_distributions_contract_id ON global_payment_distributions(contract_id);
CREATE INDEX idx_settings_user_id ON settings(user_id);

-- Triggers para updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_companies_updated_at BEFORE UPDATE ON companies
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_contracts_updated_at BEFORE UPDATE ON contracts
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_settings_updated_at BEFORE UPDATE ON settings
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Habilitar Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE companies ENABLE ROW LEVEL SECURITY;
ALTER TABLE contracts ENABLE ROW LEVEL SECURITY;
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE global_payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE global_payment_distributions ENABLE ROW LEVEL SECURITY;
ALTER TABLE settings ENABLE ROW LEVEL SECURITY;

-- Políticas RLS para profiles
CREATE POLICY "Users can view own profile" ON profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile" ON profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

-- Políticas RLS para companies
CREATE POLICY "Users can view own companies" ON companies
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own companies" ON companies
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own companies" ON companies
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own companies" ON companies
  FOR DELETE USING (auth.uid() = user_id);

-- Políticas RLS para contracts
CREATE POLICY "Users can view own contracts" ON contracts
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own contracts" ON contracts
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own contracts" ON contracts
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own contracts" ON contracts
  FOR DELETE USING (auth.uid() = user_id);

-- Políticas RLS para payments
CREATE POLICY "Users can view own payments" ON payments
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own payments" ON payments
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own payments" ON payments

CREATE POLICY "Users can insert own payments" ON payments
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own payments" ON payments
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own payments" ON payments
  FOR DELETE USING (auth.uid() = user_id);

-- Políticas RLS para global_payments
CREATE POLICY "Users can view own global payments" ON global_payments
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own global payments" ON global_payments
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own global payments" ON global_payments
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own global payments" ON global_payments
  FOR DELETE USING (auth.uid() = user_id);

-- Políticas RLS para global_payment_distributions
CREATE POLICY "Users can view own distributions" ON global_payment_distributions
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM global_payments
      WHERE global_payments.id = global_payment_distributions.global_payment_id
      AND global_payments.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can insert own distributions" ON global_payment_distributions
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM global_payments
      WHERE global_payments.id = global_payment_distributions.global_payment_id
      AND global_payments.user_id = auth.uid()
    )
  );

-- Políticas RLS para settings
CREATE POLICY "Users can view own settings" ON settings
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own settings" ON settings
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own settings" ON settings
  FOR UPDATE USING (auth.uid() = user_id);
```

4. Haz clic en "Run" para ejecutar el script
5. Verifica que se ejecutó sin errores (debería aparecer "Success. No rows returned")

### 2.2 Configurar Storage para Logos

1. Ve a **Storage** en el menú lateral
2. Haz clic en "Create a new bucket"
3. Configura el bucket:
   - **Name**: company-logos
   - **Public bucket**: ✅ Activar (para que los logos sean accesibles públicamente)
   - **File size limit**: 2 MB
   - **Allowed MIME types**: image/jpeg, image/png, image/webp
4. Haz clic en "Create bucket"

### 2.3 Configurar Políticas de Storage

**IMPORTANTE**: Como el bucket es público, Supabase ya permite las lecturas. Solo necesitas configurar políticas para subida y eliminación.

**Opción 1: Interfaz de Supabase (Recomendado para principiantes)**
1. Selecciona el bucket "company-logos"
2. Ve a la pestaña "Policies"
3. Haz clic en "New Policy"
4. Selecciona las plantillas predefinidas:
   - "Allow authenticated users to upload"
   - "Allow authenticated users to delete their own files"

**Opción 2: SQL Personalizado (Avanzado)**
1. Ve a **SQL Editor**
2. Ejecuta estas políticas:

```sql
-- Permitir que usuarios autenticados suban archivos
CREATE POLICY "Users can upload logos"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'company-logos');

-- Permitir que todos vean los logos (ya que el bucket es público)
CREATE POLICY "Anyone can view logos"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'company-logos');

-- Permitir que usuarios autenticados actualicen archivos
CREATE POLICY "Users can update logos"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id = 'company-logos');

-- Permitir que usuarios autenticados eliminen archivos
CREATE POLICY "Users can delete logos"
ON storage.objects FOR DELETE
TO authenticated
USING (bucket_id = 'company-logos');
```

**Nota**: Si quieres que cada usuario solo pueda modificar sus propios archivos, necesitarás organizar los archivos en carpetas por usuario y ajustar las políticas.

## Paso 3: Obtener las Credenciales

1. Ve a **Project Settings** (icono de engranaje en el menú lateral)
2. Ve a la sección **API**
3. Copia los siguientes valores:
   - **Project URL**: Este es tu `VITE_SUPABASE_URL`
   - **anon public**: Este es tu `VITE_SUPABASE_ANON_KEY`

## Paso 4: Configurar Variables de Entorno en el Proyecto

1. En la raíz de tu proyecto, crea un archivo `.env` (no `.env.example`)
2. Pega las credenciales:

```env
VITE_SUPABASE_URL=https://tu-proyecto.supabase.co
VITE_SUPABASE_ANON_KEY=tu-anon-key-aqui
```

3. **IMPORTANTE**: Nunca subas el archivo `.env` a Git (ya está en `.gitignore`)

## Paso 5: Instalar Dependencias y Ejecutar

```bash
# Instalar dependencias
npm install

# Ejecutar en desarrollo
npm run dev

# Construir para producción
npm run build
```

## Paso 7: Deployment en Netlify/Cloudflare

### Opción A: Netlify

1. Ve a https://netlify.com y crea una cuenta
2. Haz clic en "Add new site" → "Import an existing project"
3. Conecta tu repositorio de Git
4. Configuración de build:
   - **Build command**: `npm run build`
   - **Publish directory**: `dist`
5. En "Environment variables", agrega:
   - `VITE_SUPABASE_URL`: Tu URL de Supabase
   - `VITE_SUPABASE_ANON_KEY`: Tu clave anon de Supabase
6. Haz clic en "Deploy site"

### Opción B: Cloudflare Pages

1. Ve a https://pages.cloudflare.com
2. Haz clic en "Create a project"
3. Conecta tu repositorio
4. Configuración:
   - **Framework preset**: Vite
   - **Build command**: `npm run build`
   - **Build output directory**: `dist`
5. En "Environment variables", agrega las mismas variables que Netlify
6. Haz clic en "Save and Deploy"

## Configuración de Autenticación de Email (Opcional)

Si quieres configurar emails personalizados para recuperación de contraseña:

1. Ve a **Authentication** → **Email Templates** en Supabase
2. Personaliza las plantillas de:
   - Confirm signup
   - Magic Link
   - Change Email Address
   - Reset Password

## Respaldo de la Base de Datos

Para hacer backups automáticos:

1. Ve a **Database** → **Backups** en Supabase
2. Los proyectos Pro tienen backups automáticos diarios
3. Para proyectos Free, puedes exportar manualmente:
   - Ve a **SQL Editor**
   - Ejecuta: `pg_dump` o usa la función de exportación

## Monitoreo y Logs

1. **Database**: Ve a **Database** → **Query Performance** para ver queries lentas
2. **API**: Ve a **Project Settings** → **API** para ver uso de API
3. **Storage**: Ve a **Storage** → **Usage** para ver uso de almacenamiento
4. **Auth**: Ve a **Authentication** → **Users** para ver usuarios registrados

## Solución de Problemas Comunes

### Error: "Invalid API key"
- Verifica que copiaste correctamente `VITE_SUPABASE_ANON_KEY`
- Asegúrate de que el archivo `.env` esté en la raíz del proyecto
- Reinicia el servidor de desarrollo después de cambiar `.env`

### Error: "Row Level Security" o "new row violates row-level security policy"
- Verifica que ejecutaste todas las políticas RLS del paso 2.1
- Ve a **Database** → **Tables** y haz clic en cada tabla
- En la pestaña "Policies" verifica que existan políticas (deberían aparecer 3-4 por tabla)
- Si faltan políticas, vuelve a ejecutar el script SQL completo del paso 2.1

### No se pueden subir imágenes
- Verifica que creaste el bucket "company-logos"
- Verifica que el bucket sea público
- Verifica que las políticas de storage estén configuradas

### Sesión se pierde al recargar
- Verifica que `persistSession: true` esté en `src/lib/supabase.ts`
- Verifica que el navegador permita cookies y localStorage

## Límites del Plan Free de Supabase

- **Database**: 500 MB
- **Storage**: 1 GB
- **Bandwidth**: 2 GB/mes
- **Monthly Active Users**: Ilimitados
- **Egress**: 2 GB/mes

Para la mayoría de usuarios, el plan free es suficiente. Si necesitas más, considera el plan Pro ($25/mes).

## Seguridad

✅ **Buenas prácticas implementadas:**
- Row Level Security habilitado en todas las tablas
- Autenticación persistente con JWT
- Variables de entorno para credenciales
- Validación de datos en el frontend y backend
- HTTPS obligatorio en producción

❌ **Nunca hagas esto:**
- Subir `.env` a Git
- Usar la service_role key en el frontend
- Deshabilitar RLS en producción
- Compartir tu database password

## Soporte

- Documentación oficial: https://supabase.com/docs
- Discord de Supabase: https://discord.supabase.com
- Stack Overflow: Tag `supabase`

---

**¡Listo!** Tu aplicación de gestión de comisiones debería estar funcionando correctamente con Supabase.
