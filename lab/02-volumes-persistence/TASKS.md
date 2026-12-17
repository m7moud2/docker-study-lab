# Volumes and Bind Mounts

Named volume test:
```bash
docker volume create study-data
docker run -it --rm -v study-data:/data m7moud3bdelkawy/docker-study-lab bash
```
Inside container:
```bash
echo "test note" > /data/note.txt
exit
```
Verify data persists in a new container:
```bash
docker run --rm -v study-data:/data m7moud3bdelkawy/docker-study-lab cat /data/note.txt
```

Bind mount a host folder:
```bash
docker run -it --rm -v "$(pwd):/workspace" m7moud3bdelkawy/docker-study-lab bash
```
