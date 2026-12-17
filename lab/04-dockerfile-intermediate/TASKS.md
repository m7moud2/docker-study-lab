# Dockerfile Practice

Check `broken.Dockerfile` and fix the issues:
1. Missing `apt-get update` and `-y` flag on `apt-get install`.
2. `COPY` before `WORKDIR` and bad layer caching order.
3. Running as root instead of `USER appuser`.
4. Shell form `CMD` instead of exec form (`CMD ["python3", "/app/server.py"]`).
