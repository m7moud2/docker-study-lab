# Level 1: Docker Basics (المستوى الأساسي)

## Task 1: Explore Inside the Container
Run these commands inside your container:
- `whoami`
- `uname -a`
- `cat /etc/os-release`
- `env` (notice `LAB_VERSION=1.0`)

## Task 2: Pass Environment Variables (from Mac Terminal)
Exit or open a new Mac terminal tab, and run a new container with a custom env variable:
```bash
docker run --rm -e MY_NAME="Mahmoud" docker-study-lab:v1 printenv MY_NAME
```

## Task 3: Detached Mode + Exec + Logs (from Mac Terminal)
1. Start a container in the background keeping it alive:
   ```bash
   docker run -d --name lab1 docker-study-lab:v1 sleep 3600
   ```
2. Check it's running: `docker ps`
3. Enter it without stopping it: `docker exec -it lab1 bash`
4. Exit (`exit`), then remove it: `docker rm -f lab1`
