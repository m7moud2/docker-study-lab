# Level 6: Nginx Web Server Lab (تاسك Nginx)

Practice running, customizing, inspecting, and debugging Nginx in Docker!

## Task 1: Run Default Nginx & Open in Browser
From your Mac terminal:
```bash
docker run -d --name my-nginx -p 8080:80 nginx:latest
```
Open `http://localhost:8080` in your browser (or run `curl http://localhost:8080`).

## Task 2: Check Logs & Enter Nginx Container
```bash
docker logs my-nginx
docker exec -it my-nginx bash
```
Inside the container, check where Nginx serves files from:
```bash
ls -la /usr/share/nginx/html
cat /etc/nginx/conf.d/default.conf
exit
```

## Task 3: Serve Your Own Custom HTML Page (Bind Mount)
1. Remove the old container:
   ```bash
   docker rm -f my-nginx
   ```
2. On your Mac, create a folder and an `index.html` file:
   ```bash
   mkdir -p ~/nginx-test && echo "<h1>Hello from my custom Nginx!</h1>" > ~/nginx-test/index.html
   ```
3. Run Nginx mounting your folder to `/usr/share/nginx/html`:
   ```bash
   docker run -d --name my-nginx -p 8080:80 -v ~/nginx-test:/usr/share/nginx/html:ro nginx:latest
   ```
4. Refresh `http://localhost:8080` — you'll see your custom page!
5. Clean up when done:
   ```bash
   docker rm -f my-nginx
   ```
