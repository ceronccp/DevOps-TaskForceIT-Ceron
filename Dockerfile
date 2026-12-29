# Base Python
FROM python:3.12-slim

# Directorio de trabajo
WORKDIR /app

# Configuración Python
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Dependencias
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Código de aplicación
COPY app/ ./app/

# Puerto FastAPI
EXPOSE 8000

# Ejecutar FastAPI
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
