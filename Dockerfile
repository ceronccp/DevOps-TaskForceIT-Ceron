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

# Crear usuario y grupo no privilegiados
RUN groupadd --gid 10001 taskforceit && \
    useradd --uid 10001 --gid 10001 \
    --create-home --shell /usr/sbin/nologin taskforceit

# Asignar permisos al directorio de aplicación
RUN chown -R taskforceit:taskforceit /app

# Ejecutar como usuario no privilegiado
USER taskforceit

# Puerto FastAPI
EXPOSE 8000

# Ejecutar FastAPI
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
