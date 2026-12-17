# Level 4: Dockerfile Best Practices (مستوى متوسط)

## Challenge: Fix `broken.Dockerfile`
Open `/lab/04-dockerfile-intermediate/broken.Dockerfile` and spot the 4 mistakes:
1. Using `apt-get install` without `apt-get update` (and without `-y`).
2. `COPY` before `WORKDIR` or wrong path order hurting layer cache.
3. Running as `root` instead of creating a non-root user.
4. Wrong `CMD` syntax (shell form vs exec form) or missing `EXPOSE`.

Try rewriting a clean version on your Mac and building it with `docker build -t my-fixed-app:v1 .`!
