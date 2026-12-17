# Level 2: Volumes & Persistence (حفظ البيانات)

## Task 1: See Ephemeral Storage in Action
1. Inside a temporary container (`--rm`), create a file:
   `echo "hello" > /tmp/test.txt`
2. Exit and start a new `--rm` container -> `/tmp/test.txt` is gone!

## Task 2: Named Volume (from Mac Terminal)
Create a volume and mount it to `/data`:
```bash
docker volume create study-data
docker run -it --rm -v study-data:/data docker-study-lab:v1 bash
```
Inside the container:
```bash
echo "persistent note" > /data/note.txt
exit
```
Now run a brand new container with the same volume and check `/data/note.txt`:
```bash
docker run --rm -v study-data:/data docker-study-lab:v1 cat /data/note.txt
```

## Task 3: Bind Mount (from Mac Terminal)
Share a folder from your Mac into `/workspace` inside the container:
```bash
docker run -it --rm -v "$(pwd):/workspace" docker-study-lab:v1 bash
```
Any file you edit in `/workspace` changes immediately on your Mac!
