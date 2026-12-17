#!/usr/bin/env bash

cat << 'EOF'
============================================================
   Docker Study Lab (Zero to Intermediate) - v1.1
============================================================
Available Modules in /lab:

  0) /lab/00-quickstart-defaults/     -> Default everyday Docker tasks
  1) /lab/01-basics/                  -> Containers, exec, logs, env
  2) /lab/02-volumes-persistence/     -> Volumes & bind mounts
  3) /lab/03-networking-ports/        -> Ports, curl & custom networks
  4) /lab/04-dockerfile-intermediate/ -> Fix & optimize Dockerfiles
  5) /lab/05-compose-intermediate/    -> Multi-container Compose
  6) /lab/06-nginx-web-server/        -> Nginx server, logs & custom HTML

Quick Commands:
  cat /lab/README.md                      -> Full study roadmap
  cat /lab/00-quickstart-defaults/TASKS.md -> Start with default tasks
  cat /lab/06-nginx-web-server/TASKS.md   -> Nginx practice tasks
  python3 /lab/03-networking-ports/server.py -> Run test web server (port 8000)
============================================================
EOF
