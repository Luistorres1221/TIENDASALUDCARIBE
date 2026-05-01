# SaludCaribe Shop - Monorepo

Proyecto monorepo con frontend (TanStack Start + React) y backend.

## Estructura

```
.
├── frontend/          # Aplicación TanStack Start (React)
│   ├── src/
│   ├── package.json
│   ├── vite.config.ts
│   └── vercel.json
├── backend/           # API Backend
│   ├── src/
│   ├── package.json
│   └── supabase/
├── vercel.json        # Configuración multi-workspace
└── package.json       # Root monorepo
```

## Desarrollo Local

### Instalar dependencias
```bash
npm install
```

### Ejecutar frontend en desarrollo
```bash
cd frontend
npm run dev
```

El frontend estará disponible en `http://localhost:5173`

## Despliegue en Vercel

### Opción 1: Desplegar solo Frontend
1. Conecta tu repositorio a Vercel
2. Selecciona **Next.js** o **Vite** como framework
3. En **Root Directory**, ingresa: `frontend`
4. Vercel auto-detectará la configuración

### Opción 2: Despliegue Monorepo
1. Vercel detectará automáticamente el `vercel.json` en root
2. Desplegará ambas carpetas según la configuración

## Variables de Entorno

### Frontend (.env)
```
VITE_API_URL=https://tu-backend.vercel.app
VITE_SUPABASE_URL=tu_url
VITE_SUPABASE_ANON_KEY=tu_key
```

### Backend (.env)
```
DATABASE_URL=
SUPABASE_URL=
SUPABASE_KEY=
```

## Scripts Disponibles

### Root
- `npm run dev` - Inicia frontend en desarrollo
- `npm run build` - Build del frontend
- `npm run install:all` - Instala todas las dependencias

### Frontend
- `npm run dev` - Inicia en desarrollo
- `npm run build` - Build para producción
- `npm run preview` - Preview del build
- `npm run lint` - Ejecuta linter
- `npm run format` - Formatea el código

## Notas Importantes

- El frontend está configurado para Vercel con compilación estática
- Las rutas del API están centralizadas en las integraciones
- Supabase está configurado en `frontend/src/integrations/supabase`
- Los archivos de ambiente se deben configurar en Vercel Project Settings
