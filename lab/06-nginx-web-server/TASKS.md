# Nginx Practice

Run default nginx on port 8080:
```bash
docker run -d --name my-nginx -p 8080:80 nginx:latest
docker logs my-nginx
docker exec -it my-nginx bash
```

Serve a custom HTML page using a bind mount:
```bash
docker rm -f my-nginx
mkdir -p ~/nginx-test && echo "<h1>Hello from nginx</h1>" > ~/nginx-test/index.html
docker run -d --name my-nginx -p 8080:80 -v ~/nginx-test:/usr/share/nginx/html:ro nginx:latest
```
Open `http://localhost:8080`, then clean up:
```bash
docker rm -f my-nginx
```
