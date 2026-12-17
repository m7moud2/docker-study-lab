# Docker Study Lab (Zero -> Intermediate)

Welcome to your hands-on Docker learning environment!

## Roadmap
0. **00-quickstart-defaults**: Everyday Docker commands (`ps`, `images`, `run`, `stop`, `rm`, `prune`).
1. **01-basics**: Running containers, interactive shells, `exec`, `logs`, `ps`, `rm`, and environment variables.
2. **02-volumes-persistence**: Understanding why container data disappears on `rm`, and how to persist data using Named Volumes (`-v myvol:/data`) and Bind Mounts (`-v $(pwd):/app`).
3. **03-networking-ports**: Publishing ports (`-p 8080:8000`), testing the built-in Python server (`server.py`), and connecting two containers on a custom bridge network.
4. **04-dockerfile-intermediate**: Layer caching, `.dockerignore`, `CMD` vs `ENTRYPOINT`, non-root users, and fixing a broken Dockerfile (`broken.Dockerfile`).
5. **05-compose-intermediate**: Multi-container apps using `docker-compose.yml` (Web + Redis).
6. **06-nginx-web-server**: Running Nginx, inspecting logs, entering the container, and serving custom HTML via bind mounts.

Type `lab` at any time inside the container to see the quick menu.
