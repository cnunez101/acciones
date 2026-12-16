#!/bin/bash
set -euo pipefail

cid=$(docker run -d -p 127.0.0.1:8080:80 \
  -v "$PWD/site:/usr/share/nginx/html:ro" \
  -v "$PWD/nginx/default.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:stable-alpine)

trap 'docker rm -f "$cid" >/dev/null' EXIT

if ! curl -fsS --retry 5 --retry-all-errors --retry-delay 2 \
  http://127.0.0.1:8080/ -o respuesta.html; then
  echo "Error en el servicio HTTP"
  docker logs "$cid"
  exit 1
fi

grep -q 'Portal ASIR operativo' respuesta.html
echo "Servicio HTTP operativo"
