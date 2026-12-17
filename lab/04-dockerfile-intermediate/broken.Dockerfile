# Intentional mistakes for learning - can you spot and fix all 4?
FROM ubuntu:latest

COPY . /app
RUN apt-get install curl
RUN useradd -m appuser
CMD python3 /app/server.py
