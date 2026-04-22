# 🚀 Guía de Inicio Rápido - HRSMARTASS

## ⚡ Inicio en 3 Pasos

### 1️⃣ Preparar el Modelo

Primero, necesitas entrenar o tener el modelo de emociones:

```bash
# Opción A: Entrenar el modelo (recomendado si es la primera vez)
# Abre Jupyter y ejecuta speech_bilstm.ipynb

# Opción B: Si ya tienes el modelo entrenado
# Asegúrate de que estos archivos estén en la raíz del proyecto:
# - modelo_bilstm_emociones.h5
# - scaler.pkl (opcional pero recomendado)
```

### 2️⃣ Configurar Variables de Entorno

```bash
# Copia el archivo de ejemplo
cp .env.example .env

# Edita .env y agrega tu API key de OpenAI
# OPENAI_API_KEY=sk-...tu_key_aqui...
```

### 3️⃣ Iniciar el Sistema

**Con Docker (Recomendado):**
```bash
# Windows
start.bat

# Linux/Mac
./start.sh
```

**Sin Docker (Local):**
```bash
# Terminal 1: Servicio de Emociones
cd emotion_analyzer
start.bat  # o ./start.sh

# Terminal 2: Sistema Principal
cd cv_system_analyzer
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
streamlit run ui/streamlit_ui.py
```

## 🌐 Acceder a las Aplicaciones

Una vez iniciado:

- **Sistema Principal**: http://localhost:8501
- **API de Emociones**: http://localhost:8000
- **Documentación de API**: http://localhost:8000/docs

## 📝 Primer Uso

### 1. Analizar un CV

1. Abre http://localhost:8501
2. Sube un archivo PDF de un CV
3. Selecciona la vacante
4. Obtén el análisis y score automáticamente

### 2. Realizar una Entrevista

1. Desde el sistema principal, selecciona un candidato
2. Inicia el modo de entrevista
3. El sistema generará preguntas personalizadas
4. Graba las respuestas del candidato
5. El análisis de emociones se hará automáticamente

### 3. Probar el Análisis de Emociones

```bash
# Test básico
cd emotion_analyzer
python test_service.py

# Test con audio real
python test_service.py ruta/a/tu/audio.wav

# Usar el cliente
python client_example.py
```

## 🐳 Comandos Docker Útiles

```bash
# Ver estado de los servicios
docker-compose ps

# Ver logs en tiempo real
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f emotion_analyzer

# Reiniciar un servicio
docker-compose restart emotion_analyzer

# Detener todo
docker-compose down

# Detener y eliminar volúmenes (limpieza completa)
docker-compose down -v

# Reconstruir después de cambios
docker-compose build --no-cache
docker-compose up -d
```

## 🔧 Troubleshooting Rápido

### El servicio de emociones no arranca

```bash
# Ver logs
docker logs emotion_analyzer

# Problemas comunes:
# 1. Modelo no encontrado
cp modelo_bilstm_emociones.h5 emotion_analyzer/

# 2. Puerto ocupado
# Edita docker-compose.yml y cambia el puerto
```

### Error al procesar audio

```bash
# Verificar formato
ffprobe tu_audio.wav

# Convertir a formato compatible
ffmpeg -i audio.mp3 -ar 22050 -ac 1 audio.wav
```

### Baja precisión del modelo

1. Asegúrate de tener `scaler.pkl` en `emotion_analyzer/`
2. Verifica la calidad del audio (sin mucho ruido)
3. Considera re-entrenar con tus propios datos

### Base de datos no conecta

```bash
# Verificar que PostgreSQL esté corriendo
docker-compose ps

# Reiniciar base de datos
docker-compose restart db

# Recrear base de datos
docker-compose down -v
docker-compose up -d
```

## 📊 Estructura de Datos

### Formato de Audio Esperado

- **Formato**: WAV, MP3, FLAC (cualquiera soportado por librosa)
- **Duración mínima**: 3.1 segundos (0.6s offset + 2.5s procesados)
- **Sample rate**: Auto-convertido a 22050 Hz
- **Canales**: Auto-convertido a mono

### Respuesta del Análisis de Emociones

```json
{
  "emotion": "miedo",
  "confidence": 0.87,
  "all_probabilities": {
    "asco": 0.02,
    "enojo": 0.03,
    "felicidad": 0.01,
    "miedo": 0.87,
    "neutral": 0.05,
    "tristeza": 0.02
  },
  "is_fear": true,
  "is_neutral": false
}
```

## 🎯 Casos de Uso Comunes

### Caso 1: Análisis Post-Entrevista

```python
from emotion_analyzer.client_example import EmotionAnalyzerClient

client = EmotionAnalyzerClient()

# Analizar todos los fragmentos de la entrevista
fragmentos = ["q1.wav", "q2.wav", "q3.wav"]
result = client.analyze_batch(fragmentos)

print(f"Emoción predominante: {result['average_emotion']}")
print(f"¿Se detectó miedo?: {result['fear_detected']}")
```

### Caso 2: Monitoreo en Tiempo Real

```python
# Durante la entrevista
while entrevista_activa:
    audio = grabar_respuesta()
    emotion = client.analyze_fear_neutral(audio)
    
    if emotion['is_fear'] and emotion['confidence'] > 0.7:
        mostrar_alerta("Candidato nervioso")
```

### Caso 3: Integración Completa

Ver: `cv_system_analyzer/services/enhanced_interview_service.py`

## 📚 Recursos Adicionales

- [README Principal](README.md)
- [Documentación Emotion Analyzer](emotion_analyzer/README.md)
- [Notebook de Entrenamiento](speech_bilstm.ipynb)
- [Documentación API Interactiva](http://localhost:8000/docs)

## 🆘 Necesitas Ayuda?

1. Revisa los logs: `docker-compose logs -f`
2. Consulta la documentación de cada módulo
3. Verifica que todos los servicios estén corriendo: `docker-compose ps`
4. Asegúrate de tener las variables de entorno configuradas

## 🎉 ¡Todo Listo!

Si llegaste aquí, tu sistema debería estar funcionando. Ahora puedes:

1. ✅ Analizar CVs con LLM
2. ✅ Realizar entrevistas inteligentes
3. ✅ Detectar emociones en tiempo real
4. ✅ Generar reportes completos

---

**¿Problemas?** Revisa el troubleshooting o los logs de los servicios.
