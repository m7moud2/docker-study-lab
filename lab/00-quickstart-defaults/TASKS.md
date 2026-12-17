# Level 0: Default Everyday Docker Tasks (مهام أساسية للتعلم اليومي)

These are the core commands every Docker learner should practice until they become muscle memory.

## Task 1: Inspect Your Docker Environment
Run these from your Mac terminal:
```bash
docker ps           # Running containers
docker ps -a        # All containers (running + stopped)
docker images       # Downloaded / local images
docker system df    # Disk space used by Docker
```

## Task 2: Quick Temporary Ubuntu Session
Start a container, run a command, and auto-delete it when you exit:
```bash
docker run -it --rm ubuntu bash
```
Inside it, try: `ls -la`, `cat /etc/os-release`, then `exit`.

## Task 3: Full Container Lifecycle (Create -> Stop -> Start -> Remove)
```bash
docker run -d --name practice-box ubuntu sleep 600
docker ps
docker stop practice-box
docker ps -a
docker start practice-box
docker rm -f practice-box
```

## Task 4: Clean Up Unused Resources
```bash
docker container prune   # Remove all stopped containers
docker image prune       # Remove dangling/unused images
```
