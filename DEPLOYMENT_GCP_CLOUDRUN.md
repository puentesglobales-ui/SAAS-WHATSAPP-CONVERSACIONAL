# Guía de Despliegue a Google Cloud Run

## Requisitos Previos

1. **Cuenta de Google Cloud** con facturación activa
2. **gcloud CLI** instalado y configurado
3. **Supabase** configurado (ya existente en tu proyecto)

---

## Paso 1: Crear Proyecto en Google Cloud

```bash
# Crear nuevo proyecto
gcloud projects create whatsapp-saas --name="WhatsApp SAAS"

# Seleccionar proyecto
gcloud config set project whatsapp-saas

# Habilitar facturación (requerido)
gcloud billing projects link whatsapp-saas --billing-account=YOUR_BILLING_ACCOUNT
```

---

## Paso 2: Habilitar APIs Necesarias

```bash
gcloud services enable run.googleapis.com
gcloud services enable containerregistry.googleapis.com
gcloud services enable cloudbuild.googleapis.com
```

---

## Paso 3: Configurar Variables de Entorno

Crea un archivo `.env.production` con las siguientes variables:

```env
# Supabase (ya las tienes configuradas)
SUPABASE_URL=tu_supabase_url
SUPABASE_SERVICE_ROLE_KEY=tu_service_role_key

# OpenAI (para voz y IA)
OPENAI_API_KEY=tu_openai_key

# WhatsApp (si usas Cloud API)
WHATSAPP_TOKEN=tu_whatsapp_token
WHATSAPP_PHONE_ID=tu_phone_id
WHATSAPP_BUSINESS_ID=tu_business_id

# Servidor
NODE_ENV=production
PORT=8080
```

---

## Paso 4: Desplegar con gcloud CLI

### Opción A: Despliegue Manual

```bash
# Compilar el cliente
cd client
npm run build
cd ..

# Construir imagen Docker
gcloud builds submit --config=cloudbuild.yaml .

# También puedes hacer el despliegue directo:
gcloud run deploy whatsapp-saas \
  --source . \
  --region us-central1 \
  --platform managed \
  --allow-unauthenticated \
  --memory 2Gi \
  --cpu 2 \
  --setNODE_ENV=production,SUPABASE_URL=$-env-vars "SUPABASE_URL,SUPABASE_SERVICE_ROLE_KEY=$SUPABASE_SERVICE_ROLE_KEY"
```

### Opción B: Despliegue con Variables de Entorno

```bash
# Exporta tus variables
export SUPABASE_URL="https://tu-proyecto.supabase.co"
export SUPABASE_SERVICE_ROLE_KEY="eyJ..."

# Desplegar
gcloud run deploy whatsapp-saas \
  --image node:18-alpine \
  --region us-central1 \
  --platform managed \
  --allow-unauthenticated \
  --memory 2Gi \
  --cpu 2 \
  --set-env-vars "NODE_ENV=production,SUPABASE_URL=${SUPABASE_URL},SUPABASE_SERVICE_ROLE_KEY=${SUPABASE_SERVICE_ROLE_KEY},OPENAI_API_KEY=${OPENAI_API_KEY}"
```

---

## Paso 5: Configurar Dominio Personalizado (Opcional)

```bash
# Mapear dominio
gcloud run domain-mappings create \
  --service whatsapp-saas \
  --domain tu-dominio.com \
  --region us-central1
```

Necesitarás configurar los registros DNS en tu proveedor de dominio.

---

## Paso 6: Configurar WhatsApp

### Si usas Baileys (actual):
- La sesión se guarda en Supabase (ya configurado)
- Accede al QR en: `https://tu-servicio.cloud.run/qr-final`

### Si usas WhatsApp Cloud API:
1. Configura el webhook en Meta Developer Console
2. URL del webhook: `https://tu-servicio.cloud.run/api/webhook/whatsapp`
3. Verifica el token

---

## Configuración de Recursos Recomendados

| Recurso | Valor |
|---------|-------|
| Memoria | 2 GB |
| CPU | 2 |
| Concurrencia | 80 |
| Timeout | 300s |

---

## Mantenimiento

### Ver logs:
```bash
gcloud logs read --service=whatsapp-saas --region=us-central1
```

### Actualizar versión:
```bash
gcloud run deploy whatsapp-saas --source . --region us-central1
```

### Escalar:
```bash
gcloud run services update whatsapp-saas --min-instances=1 --max-instances=10
```

---

## Problemas Comunes

### 1. Baileys no conecta
- Asegúrate de que Supabase tiene las tablas de sesión
- Revisa los logs: `gcloud logs read`

### 2. Sesiones se pierden
- Cloud Run reinicia contenedores frecuentemente
- Usa Supabase para persistencia (ya configurado)

### 3. Timeout en startup
- Aumenta el timeout en cloudbuild.yaml
- O usa `--no-session` para desarrollo

---

##Costos Estimados

- **Cloud Run**: ~$0.40/mes (1 instancia, 2CPU, 2GB)
- **Cloud Storage**: ~$0.02/GB
- **Cloud Build**: $0.00/mes (primer 120 min/día gratis)
- **Egress**: ~$0.12/GB

Total estimado: **$5-15/mes**
