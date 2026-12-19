# Healthchecks, Limits, and Restart Policies

Run `server.py` with CPU/RAM limits, restart policy, and a healthcheck:
```bash
docker run -d --name api-prod \
  -p 8080:8000 \
  --memory="128m" --cpus="0.5" \
  --restart unless-stopped \
  --health-cmd="curl -sf http://localhost:8000 || exit 1" \
  --health-interval=10s \
  --health-retries=3 \
  m7moud3bdelkawy/docker-study-lab:latest \
  python3 /lab/03-networking-ports/server.py
```

Check health status and resource usage:
```bash
docker inspect --format '{{.State.Health.Status}}' api-prod
docker stats --no-stream api-prod
docker rm -f api-prod
```
