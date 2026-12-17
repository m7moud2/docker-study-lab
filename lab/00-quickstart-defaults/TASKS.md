# Basic Docker Commands

Check containers and images:
```bash
docker ps
docker ps -a
docker images
docker system df
```

Run a temporary container:
```bash
docker run -it --rm ubuntu bash
```

Create, stop, start, and remove a container:
```bash
docker run -d --name practice-box ubuntu sleep 600
docker ps
docker stop practice-box
docker start practice-box
docker rm -f practice-box
```

Clean up unused containers and images:
```bash
docker container prune
docker image prune
```
