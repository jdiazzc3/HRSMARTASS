# HR SMART IASSISTANT — Arquitectura (alto nivel)

```plantuml
@startuml
title HR SMART IASSISTANT - Arquitectura

skinparam defaultFontName Arial
skinparam componentStyle rectangle

actor Usuario as User
component "Streamlit UI\nui/streamlit_ui.py" as UI

package "Ingreso" {
    component "Upload CV\nservices/pdf_processor.py" as PDF
    component "Análisis CV (GPT)\nservices/cv_evaluator.py" as CVEval
    component "Coherencia semántica\nservices/semantic_service.py" as Sem
    component "SentenceTransformer\nparaphrase-multilingual-MiniLM-L12-v2" as Emb
}

package "Entrevista" {
    component "Agente entrevista\nservices/interview_service.py" as Interview
    component "ElevenLabs Voice" as Eleven
    component "Audio Receiver\nemotion_analyzer/audio_receiver.py\nFastAPI+Uvicorn" as AudioRx
    component "Emotion analyzer\nemotion_analyzer" as Emotion
}

package "Reportes" {
    component "Reporte post-entrevista\nservices/report_service.py" as Report
}

component "OpenAI ChatOpenAI\n(gpt-4o-mini, structured output)" as LLM
component "Modelos Pydantic\ncv_model.*" as Models
database "PostgreSQL\nservices/db_service.py" as DB

User --> UI

UI --> PDF
PDF --> UI : Texto extraído

UI --> CVEval
CVEval --> LLM
CVEval --> Models

UI --> Sem
Sem --> Emb
Sem --> Models

UI --> Interview
Interview --> Eleven
Interview --> AudioRx
AudioRx --> Emotion
Emotion --> UI

UI --> Report
Report --> LLM
Report --> Models

UI --> DB
Models --> DB

@enduml
```

## Notas rápidas
- Entrada: PDF → extracción de texto con PyPDF2 → análisis GPT estructurado → cálculo de coherencia semántica con embeddings (coseno).
- Entrevista: agente ElevenLabs + captura de audio local (audio_receiver) → análisis de emociones → transcripción usada en reporte.
- Reporte: usa prompts y modelos Pydantic para generar resultados estructurados; se almacena junto con métricas de coherencia.
- Configuración: variables en `.env` (OPENAI, ElevenLabs, etc.); modelo de embeddings configurable con `EMBEDDING_MODEL_NAME`.
