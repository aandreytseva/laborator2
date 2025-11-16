# Базовый образ с Ubuntu
FROM ubuntu:latest

# Обновляем пакеты и ставим Python
RUN apt update && apt install -y python3

# Рабочая директория внутри контейнера
WORKDIR /app

# Копируем наш скрипт в контейнер
COPY main.py .

# Что запускать при старте контейнера
CMD ["python3", "main.py"]
