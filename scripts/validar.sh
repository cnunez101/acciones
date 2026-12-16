#!/bin/bash
set -euo pipefail
test -s site/index.html
test -s nginx/default.conf
grep -q 'Portal ASIR operativo' site/index.html
echo "Archivos y contenido correctos"
