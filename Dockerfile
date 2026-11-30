
# Imagen base de Python
FROM python:3.12-slim

# Directorio de trabajo del contenedor
WORKDIR /app12

# Copiar el archivo de dependencias
COPY codigo/requirements.txt .

# Instalar las dependencias necesarias
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código de Django
COPY codigo/ .

# Puerto utilizado por Django
EXPOSE 8000

# Comando para iniciar el servidor Django
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
