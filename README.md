# docker-study-lab

Personal Ubuntu-based Docker image with practice tasks for learning Docker basics and intermediate topics.

Docker Hub: https://hub.docker.com/r/m7moud3bdelkawy/docker-study-lab

## Run from Docker Hub

```bash
docker run -it --name docker-lab m7moud3bdelkawy/docker-study-lab:latest
```

Inside the container, type `lab` to see the available tasks.

## Build and Run Locally

```bash
git clone https://github.com/m7moud2/docker-study-lab.git
cd docker-study-lab
docker build -t docker-study-lab .
docker run -it --name docker-lab docker-study-lab
```

## Files

- `Dockerfile`: Builds the Ubuntu image, installs CLI/network/Python tools, and sets `/lab` as the working directory.
- `lab-cli.sh`: Prints the task menu when running `lab`.
- `lab/`: Practice tasks organized by topic:
  - `00-quickstart-defaults`: Basic daily commands (`ps`, `images`, `run`, `stop`, `rm`, `prune`)
  - `01-basics`: Running containers, `exec`, `logs`, and environment variables
  - `02-volumes-persistence`: Named volumes and bind mounts
  - `03-networking-ports`: Port mapping and container networking with a Python HTTP server (`server.py`)
  - `04-dockerfile-intermediate`: Fixing common mistakes in `broken.Dockerfile`
  - `05-compose-intermediate`: Multi-container setup with Docker Compose
  - `06-nginx-web-server`: Running Nginx, checking logs, and mounting custom HTML
  - `07-multistage-optimization`: Multi-stage Dockerfile and image size optimization
  - `08-healthcheck-and-limits`: Healthchecks, CPU/memory limits, and restart policies
  - `09-nginx-reverse-proxy`: Nginx reverse proxy routing to the Python API container
