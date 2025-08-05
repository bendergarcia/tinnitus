# Dockerfile
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

ENV DJANGO_SETTINGS_MODULE=tinnitus.settings

RUN apt-get update && apt-get install -y \
    vim \
    && apt-get clean

WORKDIR /app

COPY requirements.txt .
RUN pip install --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install debugpy

COPY . .

CMD ["bash"]
# when using a .env file you can expore a port this way
# EXPOSE ${APP_API_PORT}
EXPOSE 7777 
