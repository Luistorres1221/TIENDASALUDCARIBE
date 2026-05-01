# SaludCaribe Shop - Monorepo

Plataforma de gestión interna de SaludCaribe para solicitud de insumos médicos, odontológicos, aseo y papelería.

## 🏗️ Estructura del Proyecto

```
SALUDCARIBE-SHOP/
├── frontend/                    # 🎨 Aplicación React (TanStack Start)
│   ├── src/
│   │   ├── routes/             # Rutas (TanStack Router)
│   │   ├── components/         # Componentes React + UI Radix
│   │   ├── integrations/       # Integraciones (Supabase)
│   │   ├── lib/                # Contextos (Auth, Cart)
│   │   └── server/             # Funciones servidor
│   ├── package.json
│   ├── vite.config.ts
│   ├── vercel.json            # ✅ Configuración Vercel
│   └── .env.example
│
├── backend/                     # 🔧 API Backend
│   ├── supabase/               # Configuración Supabase
│   ├── package.json
│   └── .env.example
│
├── vercel.json                 # Configuración monorepo
└── package.json                # Root workspace
```

## 📦 Instalación

### Opción 1: Instalación Rápida
```bash
npm install
```

### Opción 2: Por Carpeta
```bash
cd frontend && npm install
cd ../backend && npm install
```

## 🚀 Desarrollo Local

### Iniciar Frontend
```bash
cd frontend
npm run dev
```
Disponible en: `http://localhost:5173`

### Iniciar Backend
```bash
cd backend
npm run dev
```

## 🔨 Build para Producción

### Compilar Frontend
```bash
cd frontend
npm run build
```

Genera: `frontend/dist/`

### Preview del Build
```bash
cd frontend
npm run preview
```

## 🌐 Desplegar en Vercel

### Método 1: Automático desde Dashboard (⭐ Recomendado)

1. **Ir a Vercel**
   - Visita: https://vercel.com/new

2. **Importar Repositorio**
   - Conecta tu GitHub
   - Selecciona: `Luistorres1221/SALUDCARIBE-SHOP`

3. **Configurar**
   - **Project Name**: `saludcaribe-shop-frontend`
   - **Framework**: `Vite`
   - **Root Directory**: `./frontend` ✨
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`

4. **Variables de Entorno**
   ```
   VITE_SUPABASE_URL=your_supabase_url
   VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
   VITE_API_URL=https://api.yourdomain.com
   ```

5. **Desplegar**
   - Click en "Deploy"
   - Espera 2-3 minutos
   - ✅ ¡Listo!

### Método 2: CLI de Vercel

```bash
npm i -g vercel

cd frontend
vercel
```

Sigue las instrucciones interactivas.

## 📝 Variables de Entorno

### Frontend (`frontend/.env`)
```env
VITE_API_URL=http://localhost:3000/api
VITE_SUPABASE_URL=https://xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJxxxxxx
```

### Backend (`backend/.env`)
```env
DATABASE_URL=postgresql://user:pass@host/db
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_KEY=xxxxx
NODE_ENV=production
```

## 🧪 Verificación Post-Despliegue

- [ ] Sitio carga en `https://saludcaribe-shop.vercel.app`
- [ ] No hay errores en console (F12)
- [ ] API conecta correctamente
- [ ] Autenticación Supabase funciona
- [ ] Carrito actualiza correctamente
- [ ] Admin panel accesible

## 📚 Documentación Adicional

- **[Guía Rápida Vercel](./VERCEL_QUICKSTART.md)**
- **[Guía de Despliegue Detallada](./DEPLOYMENT.md)**
- **[Estructura del Proyecto](./ESTRUCTURA.md)**
- **[Seguridad](./SECURITY.md)**
- **[GitHub Actions](./GITHUB_ACTIONS.md)**

## 🛠️ Scripts Disponibles

### Frontend
```bash
npm run dev        # Desarrollo local
npm run build      # Build producción
npm run preview    # Preview del build
npm run lint       # Linter
npm run format     # Formatear código
npm run start      # Start preview
```

### Root
```bash
npm run dev        # Dev frontend
npm run build      # Build frontend
npm run install:all # Instalar todo
```

## ✨ Stack Tecnológico

### Frontend
- **React 19** - UI Framework
- **TanStack Start** - Meta-framework
- **TanStack Router** - Routing
- **TailwindCSS** - Styling
- **Radix UI** - Componentes
- **Supabase** - Backend as a Service
- **React Query** - Data fetching
- **Vite** - Build tool

### Backend
- **Supabase** - Database + Auth
- **Express** (opcional)
- **Node.js**

## 🔐 Seguridad

- ✅ Variables de entorno en Vercel Project Settings
- ✅ No commitear `.env`
- ✅ CORS configurado
- ✅ Autenticación Supabase RLS

## 🐛 Troubleshooting

### Build fallando
```bash
# Limpiar cache
rm -rf frontend/dist node_modules
npm install
npm run build
```

### Errores de módulos
```bash
# Reinstalar dependencias
cd frontend
npm install --force
```

### Vercel no detecta cambios
```bash
git add .
git commit -m "Update"
git push origin main
```

## 📞 Soporte

Para issues o preguntas, contacta al equipo de desarrollo.

---

**Última actualización:** 2026-04-30
**Status:** ✅ Producción-Ready
