#!/bin/bash
set -euo pipefail

cd /app
umask 077
mkdir -p data/storage data/logs data/result
export AVITO_DOCKER_WEB=1
if [[ ! -f data/config.toml ]]; then
    cp config.example.toml data/config.toml
fi
cd /app/data
exec python /app/docker_web.py
