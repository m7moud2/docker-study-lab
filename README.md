# docker-study-lab

Personal Ubuntu-based Docker image and hands-on lab tasks for practicing Docker basics and intermediate concepts.

## Pull & Run from Docker Hub

```bash
docker run -it --name docker-lab m7moud3bdelkawy/docker-study-lab:latest
```

Once inside the container, type `lab` anytime to view the task menu.

## Build Locally

```bash
docker build -t docker-study-lab .
docker run -it --name docker-lab docker-study-lab
```

## Project Structure

- `Dockerfile` — Ubuntu base image with CLI, networking, and Python tools
- `lab-cli.sh` — Helper script installed as `/usr/local/bin/lab`
- `lab/` — Hands-on practice modules (`00-quickstart-defaults` through `06-nginx-web-server`)
