# Nginx Reverse Proxy to Python API

1. Create a custom bridge network:
```bash
docker network create proxy-net
```

2. Start the backend API container on `proxy-net`:
```bash
docker run -d --name api --network proxy-net \
  m7moud3bdelkawy/docker-study-lab:latest \
  python3 /lab/03-networking-ports/server.py
```

3. Run Nginx with `nginx.conf` from this folder mounted to `/etc/nginx/conf.d/default.conf`:
```bash
docker run -d --name gateway --network proxy-net -p 8080:80 \
  -v "$(pwd)/nginx.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:latest
```

4. Test through Nginx on port 8080, then clean up:
```bash
curl http://localhost:8080
docker rm -f gateway api
docker network rm proxy-net
```
