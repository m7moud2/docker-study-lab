# Multi-Stage Build Optimization

Compare single-stage vs multi-stage image size using `Dockerfile.multistage`:
```bash
docker build -f Dockerfile.multistage -t lab-slim:v1 .
docker images lab-slim:v1
```

Inspect layers and size breakdown:
```bash
docker history lab-slim:v1
```
