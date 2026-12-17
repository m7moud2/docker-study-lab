# Basics

Check inside the container:
```bash
whoami
uname -a
cat /etc/os-release
env
```

Pass an env variable from the host:
```bash
docker run --rm -e MY_NAME="Mahmoud" m7moud3bdelkawy/docker-study-lab printenv MY_NAME
```

Run in background and exec into it:
```bash
docker run -d --name lab1 m7moud3bdelkawy/docker-study-lab sleep 3600
docker ps
docker exec -it lab1 bash
docker rm -f lab1
```
