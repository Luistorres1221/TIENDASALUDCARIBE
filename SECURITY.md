# 🔐 SECURITY.md - Guía de Seguridad

## Secretos y Variables de Entorno

### ❌ NUNCA commitear

```env
.env           # Variables locales
.env.local     # Variables de desarrollo
.vercel/       # Token de Vercel
```

Estos archivos deben estar en `.gitignore` ✅

### ✅ SI commitear

```env
.env.example   # Template sin valores reales
components/    # Código
src/           # Código
```

## Configuración en Vercel

### Paso 1: Ir a Project Settings
```
https://vercel.com/[tu-proyecto]/settings/environment-variables
```

### Paso 2: Agregar Variables

| Variable | Valor | Scope |
|----------|-------|-------|
| `VITE_SUPABASE_URL` | Tu URL Supabase | Production, Preview, Development |
| `VITE_SUPABASE_ANON_KEY` | Tu anon key | Production, Preview, Development |
| `VITE_API_URL` | URL API | Production, Preview, Development |

### Paso 3: Re-desplegar

Después de agregar variables:
1. Ir a "Deployments"
2. Seleccionar último deployment
3. Click en "Redeploy"

## Supabase - Configuración de Seguridad

### Fila Level Security (RLS)

**Habilitar RLS en todas las tablas:**

```sql
-- En Supabase SQL Editor
ALTER TABLE productos ENABLE ROW LEVEL SECURITY;
ALTER TABLE pedidos ENABLE ROW LEVEL SECURITY;
ALTER TABLE usuarios ENABLE ROW LEVEL SECURITY;
```

### Políticas de Seguridad (Ejemplo)

```sql
-- Solo usuarios autenticados pueden ver productos
CREATE POLICY "usuarios_pueden_ver_productos"
ON productos FOR SELECT
USING (auth.role() = 'authenticated_user');

-- Solo dueños pueden ver sus pedidos
CREATE POLICY "usuarios_ven_sus_pedidos"
ON pedidos FOR SELECT
USING (auth.uid() = user_id);
```

## CORS - Control de Orígenes

### Vercel

Vercel maneja CORS automáticamente para assets estáticos.

Para API personalizado, configurar en backend:

```javascript
app.use(cors({
  origin: [
    'https://saludcaribe-shop.vercel.app',
    'http://localhost:5173'
  ],
  credentials: true
}));
```

## Auditoría

### Revisar Logs Regularmente

1. **Vercel Dashboard**
   - Deployments → últimos builds
   - Settings → Audit Log

2. **Supabase**
   - Database → Logs
   - Auth → Log Explorer

3. **GitHub**
   - Actions → workflow logs
   - Security → Dependabot

## Actualizar Dependencias

### Seguridad

```bash
cd frontend
npm audit                # Ver vulnerabilidades
npm audit fix           # Arreglar automáticamente
npm audit fix --force   # Forzar fixes
```

### Mantener actualizado

```bash
npm outdated            # Ver qué está viejo
npm update              # Actualizar minor/patch
npm install @latest    # Actualizar todo
```

## Proteger la rama main

### En GitHub

1. Ir a: Settings → Branches → Branch protection rules
2. Agregar rule para `main`:
   - ✅ Require pull request reviews
   - ✅ Require status checks to pass
   - ✅ Require branches to be up to date

## Autenticación en Frontend

### Mejor práctica

```typescript
// ✅ Almacenar en sessionStorage (no localStorage)
sessionStorage.setItem('auth_token', token);

// ❌ NUNCA en localStorage para tokens sensibles
localStorage.setItem('auth_token', token); // Evitar

// ✅ Usar Supabase Auth helpers
const { data } = await supabase.auth.getSession();
```

## API Keys

### Pública vs Privada

```env
# ✅ VITE_SUPABASE_ANON_KEY - Pública, seguro en frontend
VITE_SUPABASE_ANON_KEY=eyJxxxx

# ❌ SUPABASE_SERVICE_ROLE_KEY - Privada, NUNCA en frontend
SUPABASE_SERVICE_ROLE_KEY=eyJxxxx  # Solo en backend
```

## Monitoreo

### Vercel Analytics

1. Project Settings → Monitoring
2. Habilitar Web Analytics
3. Ver metrics en Dashboard

### Error Tracking

Integrar con Sentry (opcional):

```bash
npm install @sentry/react
```

Configurar en `frontend/src/main.tsx`:

```typescript
import * as Sentry from "@sentry/react";

Sentry.init({
  dsn: process.env.VITE_SENTRY_DSN,
  environment: process.env.NODE_ENV,
});
```

## Checklist de Seguridad

- [ ] `.env` en `.gitignore`
- [ ] Variables en Vercel Project Settings
- [ ] RLS habilitado en Supabase
- [ ] No hay tokens en código
- [ ] CORS configurado correctamente
- [ ] GitHub branch protection habilitado
- [ ] Dependencias auditadas (`npm audit`)
- [ ] Logs monitoreados regularmente

## 🆘 Incidente de Seguridad

Si sospechas compromiso:

1. **Revocar tokens inmediatamente**
   - Supabase → API → Regenerate keys
   - Vercel → Settings → Tokens → Rotate

2. **Auditar acceso**
   - GitHub → Security → Recent activity
   - Vercel → Audit log

3. **Cambiar contraseñas**
   - GitHub password
   - Supabase password

4. **Notificar al equipo**
   - Contactar maintainers
   - Documentar incidente

---

**Referencias:**
- Supabase Security: https://supabase.com/docs/guides/auth
- Vercel Security: https://vercel.com/security
- OWASP Top 10: https://owasp.org/www-project-top-ten/
