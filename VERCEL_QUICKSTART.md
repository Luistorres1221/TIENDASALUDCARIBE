# 🚀 GUÍA RÁPIDA DE DESPLIEGUE EN VERCEL

## ✅ Checklist Previo

- [ ] Código pusheado al repositorio
- [ ] Variables de Supabase obtenidas
- [ ] Cuenta Vercel creada
- [ ] GitHub conectado a Vercel

## 📋 Pasos para Desplegar

### 1️⃣ Ir a Vercel Dashboard
```
https://vercel.com/dashboard
```

### 2️⃣ Crear Nuevo Proyecto
- Click en "Add New..." → "Project"
- Click en "Import Git Repository"

### 3️⃣ Seleccionar Repositorio
- Busca: `TIENDASALUDCARIBE`
- Click en "Import"

### 4️⃣ Configuración del Proyecto

| Campo | Valor |
|-------|-------|
| **Project Name** | tiendasaludcaribe-frontend |
| **Framework Preset** | Vite ✨ |
| **Root Directory** | `./frontend` |
| **Build Command** | `npm run build` |
| **Output Directory** | `dist` |
| **Install Command** | `npm install` |

### 5️⃣ Variables de Entorno

Agrega estas en "Environment Variables":

```env
VITE_SUPABASE_URL=<tu_url_supabase>
VITE_SUPABASE_ANON_KEY=<tu_anon_key>
VITE_API_URL=<tu_api_url_o_local>
```

**📌 Dónde encontrar estas variables:**

1. **VITE_SUPABASE_URL** y **VITE_SUPABASE_ANON_KEY**
   - Ir a: https://app.supabase.com
   - Proyecto → Settings → API
   - Copiar "Project URL" y "anon public key"

2. **VITE_API_URL** (opcional)
   - Si tienes backend: URL del API
   - Si no: dejar como `http://localhost:3000/api`

### 6️⃣ Desplegar
- Click en "Deploy"
- Esperar 2-3 minutos
- ✅ ¡Listo!

## 🎯 URL Después del Despliegue

Tu sitio estará disponible en:
```
https://tiendasaludcaribe.vercel.app
```

(O el nombre que hayas puesto en "Project Name")

## ✨ Configuración Automática

Vercel detectará automáticamente:
- ✅ Framework: Vite
- ✅ Build command
- ✅ Output directory
- ✅ Node version

## 🔄 Despliegues Automáticos

Desde ahora, cada vez que hagas push a `main`:
```bash
git add .
git commit -m "Update"
git push origin master
```

Vercel construirá y desplegará automáticamente ⚡

## 🐛 Si Algo Sale Mal

### Build fallando
1. Ir a "Deployments" tab
2. Click en el deployment fallido
3. Ver "Build Logs"
4. Buscar errores rojos

### Variables no se aplican
1. Ir a "Settings" → "Environment Variables"
2. Verificar que estén agregadas
3. Volver a desplegar

### Sitio aún ve versión vieja
1. Click en "Redeploy"
2. Limpiar caché del navegador (Ctrl+Shift+Delete)

## 📞 Comando de Emergencia: Redeploy

Si necesitas forzar un nuevo despliegue:

```bash
git add .
git commit -m "Fix: Force redeploy"
git push origin main
```

O desde Vercel dashboard:
- Deployments → último deployment → "Redeploy" → "Redeploy"

## 📱 Verificación Post-Despliegue

Después del despliegue, verifica:

1. **Carga el sitio**
   - https://saludcaribe-shop.vercel.app

2. **Abre DevTools** (F12)
   - Pestaña "Console"
   - No deben haber errores rojos

3. **Prueba funcionalidad**
   - Login con Supabase
   - Agregar productos al carrito
   - Ver página admin

4. **Network** (F12 → Network)
   - Las requests van a Supabase correctamente

## 🎉 ¡Felicidades!

Tu aplicación está en producción y disponible globalmente.

---

**Preguntas?** Revisar:
- Frontend logs: `https://vercel.com/[tu-proyecto]/deployments`
- Supabase logs: `https://app.supabase.com`
- TanStack docs: `https://tanstack.com/start`
