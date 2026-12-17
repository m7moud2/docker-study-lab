# Level 3: Networking & Ports (الشبكات والبورتات)

## Task 1: Run the Built-in Web Server & Publish Port
From your Mac terminal, run:
```bash
docker run -d --name web-lab -p 8080:8000 docker-study-lab:v1 python3 /lab/03-networking-ports/server.py
```
Then open `http://localhost:8080` in your browser or run `curl http://localhost:8080`.
Clean up when done: `docker rm -f web-lab`

## Task 2: Container-to-Container Communication (Custom Network)
1. Create a bridge network on your Mac:
   ```bash
   docker network create lab-net
   ```
2. Run the server container on `lab-net`:
   ```bash
   docker run -d --name api --network lab-net docker-study-lab:v1 python3 /lab/03-networking-ports/server.py
   ```
3. Run a client container on the SAME network and call `api` by its container name!
   ```bash
   docker run --rm --network lab-net docker-study-lab:v1 curl -s http://api:8000
   ```
4. Clean up: `docker rm -f api && docker network rm lab-net`
