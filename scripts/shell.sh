#!/usr/bin/env bash
set -euo pipefail

xhost +local:docker
docker compose run --rm champ bash
