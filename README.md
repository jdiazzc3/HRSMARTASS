# 🎯 HR SMART IASSISTANT

Manual de usuario del sistema de reclutamiento con IA para publicar vacantes, analizar CVs, conducir entrevistas y revisar resultados en el panel administrativo.

## 1. Qué hace el sistema

El sistema permite realizar el flujo completo de selección:

- Consultar vacantes activas.
- Elegir una vacante y revisar su detalle.
- Cargar un CV en PDF para análisis automático.
- Generar una evaluación del perfil con IA.
- Iniciar una entrevista guiada por voz.
- Analizar emociones durante la entrevista.
- Revisar el reporte final desde el panel admin.

## 2. Requisitos

- Windows, macOS o Linux.
- Python 3.11 o superior.
- PostgreSQL en ejecución.
- Variables de entorno configuradas en `.env`.
- API Key de OpenAI.
- API Key de ElevenLabs para la entrevista por voz.

## 3. Instalación y arranque

### Opción recomendada: Docker

```bash
docker-compose up -d
```

### Opción local

1. Inicia PostgreSQL.
2. Levanta el analizador de emociones en `emotion_analyzer/`.
3. Ejecuta la app principal en `cv_system_analyzer/`.

```bash
cd emotion_analyzer
python app.py
```

```bash
cd cv_system_analyzer
streamlit run ui/streamlit_ui.py
```

## 4. Uso para candidatos

### Paso 1. Seleccionar un puesto

En la pantalla inicial se muestran las vacantes activas. El candidato puede revisar el resumen de cada una y elegir la que desea postular.

### Paso 2. Cargar el CV

El sistema permite subir un archivo PDF con el botón de carga. Cuando el archivo es válido, se extrae el texto y se muestra el resultado del análisis.

### Paso 3. Revisar el análisis

El sistema muestra:

- Porcentaje de ajuste al puesto.
- Coherencia semántica CV vs. puesto.
- Habilidades detectadas.
- Fortalezas y áreas de desarrollo.

Si el candidato desea continuar, puede pasar a la entrevista.

### Paso 4. Iniciar la entrevista

La entrevista se conecta con un agente conversacional. El sistema guía al candidato para iniciar la sesión, autorizar micrófono y responder las preguntas.

### Paso 5. Finalizar el proceso

Cuando la entrevista termina, el sistema procesa la transcripción, analiza las emociones y muestra la pantalla de cierre.

## 5. Uso para administradores

### Dashboard

El panel admin permite ver:

- Total de candidatos.
- Promedio de puntuación.
- Distribución de recomendaciones.
- Candidatos por puesto.
- Detalle completo de cada candidato.

### Gestión de vacantes

Desde esta vista se pueden:

- Crear nuevas vacantes.
- Editar vacantes existentes.
- Activar o desactivar vacantes.
- Eliminar vacantes.

### Reporte del candidato

El detalle incluye el análisis del CV, la entrevista, la coherencia semántica y el análisis emocional.

## 6. Flujo completo

1. El candidato entra al sistema y selecciona una vacante.
2. Sube su CV en PDF.
3. El sistema extrae el texto y genera el análisis.
4. El candidato inicia la entrevista por voz.
5. El sistema registra transcripción y emociones.
6. El administrador revisa el reporte final.

## 7. Capturas de pantalla

### Inicio del sistema

![Vista inicial del candidato](capturas/dashboard_user.png)

### Selección de puesto

![Selección de puesto](capturas/vacante_user.png)

### Análisis de CV

![Carga y análisis de CV](capturas/cv_analisis1.png)

![Resultado del análisis de CV](capturas/cv_analisis2.png)

### Entrevista

![Entrevista antes de iniciar](capturas/entrevista_1.png)

![Entrevista en curso](capturas/entrevista_2.png)

### Cierre del proceso

![Finalización de la entrevista](capturas/final_entrevista.png)

![Cierre final del postulante](capturas/final_postulacion.png)

### Panel administrativo

![Dashboard administrativo](capturas/dashboard_admin.png)

![Gestión de vacantes](capturas/gestion_vacante.png)

![Crear vacante](capturas/agregar_vacante.png)

### Reporte emocional

![Reporte de emociones](capturas/emotions_report.png)

## 8. Componentes principales

- `cv_system_analyzer/`: interfaz principal, análisis de CV, entrevistas y reportes.
- `emotion_analyzer/`: microservicio FastAPI para análisis emocional.
- `docker-compose.yml`: orquestación de la aplicación y la base de datos.
- `modelo_bilstm_emociones.h5`: modelo de emociones.

## 9. Configuración básica

Archivo `.env` sugerido:

```env
OPENAI_API_KEY=tu_api_key_aqui
ELEVENLABS_API_KEY=tu_api_key_aqui
DB_HOST=localhost
DB_PORT=5432
DB_NAME=hrsmartdb
DB_USER=hradmin
DB_PASSWORD=hrpassword
EMOTION_ANALYZER_URL=http://localhost:8000
```

## 10. Notas de uso

- El PDF debe contener texto legible; los PDFs escaneados pueden fallar.
- La entrevista requiere conexión a Internet para ElevenLabs.
- Si el analizador de emociones no está disponible, la entrevista puede continuar, pero el reporte emocional quedará incompleto.

## 11. Soporte de desarrollo

Si necesitas extender el sistema, revisa:

- [cv_system_analyzer/README.md](cv_system_analyzer/README.md)
- [emotion_analyzer/README.md](emotion_analyzer/README.md)
- [ARCHITECTURE.md](ARCHITECTURE.md)
- Insights sobre áreas de mejora del candidato

## 🧪 Testing

### Test del Sistema Completo

```bash
# 1. Verificar que todos los servicios estén arriba
docker-compose ps

# 2. Test del servicio de emociones
cd emotion_analyzer
python test_service.py

# 3. Test con audio real
python test_service.py path/to/audio.wav

# 4. Test del cliente
python client_example.py
```

## 📚 Documentación Adicional

- [Documentación del Emotion Analyzer](emotion_analyzer/README.md)
- [Notebook de entrenamiento](speech_bilstm.ipynb)
- [API Docs interactivas](http://localhost:8000/docs) (cuando el servicio esté corriendo)

## 🛠️ Troubleshooting

### El servicio de emociones no arranca
```bash
# Verificar logs
docker logs emotion_analyzer

# Problemas comunes:
# 1. Modelo no encontrado → Copiar modelo_bilstm_emociones.h5
# 2. Puerto ocupado → Cambiar puerto en docker-compose.yml
# 3. Memoria insuficiente → Asignar más RAM a Docker
```

### Error al analizar audio
```bash
# 1. Verificar formato del audio
ffprobe audio.wav

# 2. Convertir a formato compatible
ffmpeg -i audio.mp3 -ar 22050 -ac 1 audio.wav

# 3. Verificar duración (mínimo 3.1 segundos)
```

### Baja precisión en emociones
1. Asegúrate de usar el `scaler.pkl` correcto
2. Verifica la calidad del audio (sin ruido de fondo)
3. Considera re-entrenar el modelo con tus propios datos

## 🔮 Roadmap

- [ ] Integración completa de emociones en UI de entrevistas
- [ ] Dashboard de métricas emocionales
- [ ] Análisis de video (expresiones faciales)
- [ ] Reportes PDF con gráficos de emociones
- [ ] Integración con calendarios para agendar entrevistas
- [ ] API de webhooks para notificaciones
- [ ] Multi-idioma en entrevistas

## 👥 Contribución

Este es un proyecto en desarrollo. Para contribuir:
1. Fork el repositorio
2. Crea una rama para tu feature
3. Haz commits con mensajes descriptivos
4. Crea un Pull Request

## 📄 Licencia

[Especificar licencia]

## 📞 Soporte

Para preguntas o problemas:
1. Revisa la documentación de cada módulo
2. Verifica los logs de los servicios
3. Consulta los issues del repositorio

---

**Versión:** 1.0.0  
**Última actualización:** Febrero 2026  
**Desarrollado con:** 🧠 BiLSTM + 🤖 LLM + 🐍 Python + 🐳 Docker
