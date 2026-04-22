@echo off
REM Script de inicio rápido para todo el sistema HRSMARTASS

echo.
echo ================================================================
echo   HRSMARTASS - Sistema Inteligente de Recursos Humanos
echo ================================================================
echo.

REM Verificar archivo .env
if not exist ".env" (
    echo [ADVERTENCIA] No se encontro archivo .env
    echo.
    if exist ".env.example" (
        echo Creando .env desde .env.example...
        copy .env.example .env
        echo.
        echo Por favor, edita el archivo .env y agrega tu OPENAI_API_KEY
        echo Luego ejecuta este script nuevamente.
        echo.
        pause
        exit /b 1
    ) else (
        echo ERROR: No se encontro .env.example
        pause
        exit /b 1
    )
)

REM Verificar que exista el modelo
if not exist "modelo_bilstm_emociones.h5" (
    echo.
    echo [ERROR] No se encontro modelo_bilstm_emociones.h5
    echo.
    echo El modelo es necesario para el analisis de emociones.
    echo.
    echo Opciones:
    echo 1. Entrena el modelo ejecutando speech_bilstm.ipynb
    echo 2. Copia el modelo pre-entrenado a este directorio
    echo.
    pause
    exit /b 1
)

echo [1/3] Verificando Docker...
docker --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker no esta instalado o no esta en el PATH
    echo Por favor, instala Docker Desktop desde https://www.docker.com/
    pause
    exit /b 1
)

docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker Compose no esta instalado
    pause
    exit /b 1
)

echo   Docker y Docker Compose encontrados
echo.

echo [2/3] Construyendo servicios...
docker-compose build

if errorlevel 1 (
    echo ERROR: Fallo al construir los servicios
    pause
    exit /b 1
)

echo.
echo [3/3] Iniciando servicios...
docker-compose up -d

if errorlevel 1 (
    echo ERROR: Fallo al iniciar los servicios
    pause
    exit /b 1
)

echo.
echo ================================================================
echo   SERVICIOS INICIADOS CORRECTAMENTE
echo ================================================================
echo.
echo Servicios disponibles:
echo.
echo   - Sistema Principal (Streamlit)
echo     URL: http://localhost:8501
echo.
echo   - Servicio de Emociones (API)
echo     URL: http://localhost:8000
echo     Docs: http://localhost:8000/docs
echo.
echo   - Base de Datos PostgreSQL
echo     Puerto: 5432
echo.
echo ================================================================
echo.
echo Comandos utiles:
echo   - Ver logs:          docker-compose logs -f
echo   - Detener servicios: docker-compose down
echo   - Reiniciar:         docker-compose restart
echo   - Ver estado:        docker-compose ps
echo.
echo Presiona Ctrl+C en otra terminal para ver logs en tiempo real
echo.

REM Esperar a que los servicios estén listos
echo Esperando a que los servicios esten listos...
timeout /t 5 /nobreak >nul

REM Verificar health checks
echo.
echo Verificando estado de los servicios...
docker-compose ps

echo.
echo [OPCIONAL] ¿Deseas ver los logs en tiempo real? (S/N)
set /p view_logs="Respuesta: "

if /i "%view_logs%"=="S" (
    docker-compose logs -f
) else (
    echo.
    echo Sistema listo para usar. Abre http://localhost:8501 en tu navegador.
    echo.
)

pause
