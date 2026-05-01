# 🤖 GitHub Actions - CI/CD Automático

Este proyecto incluye un workflow de GitHub Actions que:
- ✅ Construye el frontend en cada push
- ✅ Ejecuta linter
- ✅ Despliega automáticamente en Vercel

## 🔧 Configuración Inicial

### 1️⃣ Obtener Vercel Token

```bash
# En tu máquina local
vercel login
vercel link --project tiendasaludcaribe-frontend
```

Esto creará `.vercel/project.json` con:
- `projectId`
- `orgId`

### 2️⃣ Agregar Secrets a GitHub

Ir a: `https://github.com/Luistorres1221/TIENDASALUDCARIBE/settings/secrets/actions`

Agregar estos secrets:

| Secret | Valor |
|--------|-------|
| `VERCEL_TOKEN` | Tu token de Vercel (de `vercel login`) |
| `VERCEL_ORG_ID` | De `.vercel/project.json` → `"orgId"` |
| `VERCEL_PROJECT_ID` | De `.vercel/project.json` → `"projectId"` |
| `VERCEL_ORG_SLUG` | Tu usuario/organización de Vercel |
| `VITE_SUPABASE_URL` | De Supabase → Settings → API |
| `VITE_SUPABASE_ANON_KEY` | De Supabase → Settings → API |
| `VITE_API_URL` | Tu API URL (local o producción) |

**Encontrar estos valores:**

```bash
# Ejecutar en la carpeta del proyecto
cat .vercel/project.json
```

Salida esperada:
```json
{
  "projectId": "prj_xxxxx",
  "orgId": "team_xxxxx"
}
```

### 3️⃣ Verificar Workflow

Ir a: `https://github.com/Luistorres1221/SALUDCARIBE-SHOP/actions`

Ver que aparezca: `Build & Deploy Frontend`

## 📊 Uso

### Trigger automático

El workflow se ejecuta cuando:
- ✅ Push a `main` o `master`
- ✅ Cambios en `frontend/` o `.github/workflows/`
- ✅ Pull Request a `main` o `master`

### Ver logs

1. Ir a: `Actions` tab en GitHub
2. Seleccionar último workflow
3. Ver logs en "Build" o "Deploy"

### Ejemplo de salida exitosa

```
✅ Build successful! Files: 125
✅ Deploy to Vercel completed
URL: https://tiendasaludcaribe.vercel.app
```

## 🚀 Flujo de Despliegue

```
git push origin main
         ↓
GitHub Actions inicia
         ↓
1. Instala dependencias
2. Ejecuta linter
3. Construye aplicación
         ↓
4. Despliega en Vercel
         ↓
✅ Disponible en producción
```

## 🛠️ Troubleshooting

### Workflow no ejecuta

- [ ] Verificar que los cambios estén en `frontend/`
- [ ] Verificar rama es `main` o `master`
- [ ] Ir a "Actions" → "Run workflow" → seleccionar rama

### Build falla

- [ ] Ver logs en GitHub Actions
- [ ] Buscar error en "Build" step
- [ ] Verificar que `npm run build` funciona localmente

### Deploy falla

- [ ] Verificar secrets están agregados correctamente
- [ ] Verificar `VERCEL_TOKEN` es válido
- [ ] Verificar `VERCEL_PROJECT_ID` es correcto

### Desactivar auto-deploy

Editar `.github/workflows/deploy.yml`:
```yaml
deploy:
  needs: build
  if: github.event_name == 'push' && false  # Cambiar a 'false'
```

## 📝 Personalización

### Cambiar rama de despliegue

En `.github/workflows/deploy.yml`:
```yaml
if: github.event_name == 'push' && github.ref == 'refs/heads/master'
   # Cambiar 'master' por tu rama
```

### Agregar más steps

Ejemplo - Enviar notificación en Slack:
```yaml
- name: Notify Slack
  run: |
    curl -X POST ${{ secrets.SLACK_WEBHOOK }} \
      -d "Despliegue completado: https://tiendasaludcaribe.vercel.app"
```

## ✨ Próximos Pasos

1. ✅ Configurar secrets
2. ✅ Hacer push a `main`
3. ✅ Ver workflow en "Actions"
4. ✅ Verificar despliegue en Vercel
5. 🎉 ¡Listo!

---

**Referencia:** https://github.com/vercel/action
