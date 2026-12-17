# Fix the mistakes in this Dockerfile
FROM ubuntu:latest

COPY . /app
RUN apt-get install curl
RUN useradd -m appuser
CMD python3 /app/server.py
