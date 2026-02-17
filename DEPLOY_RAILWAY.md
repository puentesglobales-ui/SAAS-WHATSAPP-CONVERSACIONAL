# ========================================
# GUIA RAILWAY - DESPLIEGUE SIMPLE
# ========================================

## OPCION 1: Sin instalar nada (Recomendada)

### Paso 1: Sube tu código a GitHub
```bash
# Si ya tienes git:
git add .
git commit -m "Preparado para Railway"
git push origin main
```

### Paso 2: Conecta GitHub a Railway
1. Ve a https://railway.app
2. Inicia sesión con GitHub
3. Click "New Project"
4. Selecciona "Deploy from GitHub repo"
5. Elige tu repositorio

### Paso 3: Configura variables
En Railway dashboard, ve a "Variables" y añade:

```
SUPABASE_URL=https://tu-proyecto.supabase.co
SUPABASE_SERVICE_ROLE_KEY=tu_clave_secreta
OPENAI_API_KEY=tu_key_openai
NODE_ENV=production
PORT=3000
```

### Paso 4: Despliega
- Click "Deploy"
- Esperá ~3-5 minutos
- Listo! ✅

---

## OPCION 2: Con CLI (más control)

### Instalación
```bash
npm install -g @railway/cli
```

### Login
```bash
railway login
```

### Despliegue rápido
```bash
railway init
railway up
railway domain
```

---

## VARIABLES REQUERIDAS

| Variable | Ejemplo |
|----------|---------|
| SUPABASE_URL | https://xxxx.supabase.co |
| SUPABASE_SERVICE_ROLE_KEY | eyJhbGciOiJIUzI1NiIs... |
| OPENAI_API_KEY | sk-... |
| NODE_ENV | production |
| PORT | 3000 |

---

## VERIFICAR DESPLIEGUE

```bash
# Ver logs
railway logs

# Ver estado
railway status
```

---

## PROBLEMAS COMUNES

### "Client/dist not found"
Solución: El build ya está incluido. Railway lo hace automáticamente.

### Sesión de WhatsApp se pierde
Normal en contenedores. La sesión se guarda en Supabase.

### QR no aparece
Revisa los logs: `railway logs`
