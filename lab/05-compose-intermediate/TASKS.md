# Level 5: Docker Compose (تشغيل أكتر من خدمة مع بعض)

Copy `docker-compose.yml` from this folder to a folder on your Mac, then run:
```bash
docker compose up -d
docker compose ps
curl http://localhost:8080
docker compose down
```

Practice:
- Scale or check logs: `docker compose logs -f web`
- Inspect the auto-created network: `docker network ls`
