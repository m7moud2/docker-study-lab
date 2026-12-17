# Networking and Ports

Run the python server and expose port 8080:
```bash
docker run -d --name web-lab -p 8080:8000 m7moud3bdelkawy/docker-study-lab python3 /lab/03-networking-ports/server.py
curl http://localhost:8080
docker rm -f web-lab
```

Container-to-container over a custom bridge network:
```bash
docker network create lab-net
docker run -d --name api --network lab-net m7moud3bdelkawy/docker-study-lab python3 /lab/03-networking-ports/server.py
docker run --rm --network lab-net m7moud3bdelkawy/docker-study-lab curl -s http://api:8000
docker rm -f api && docker network rm lab-net
```
