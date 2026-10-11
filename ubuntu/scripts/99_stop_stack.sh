#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
docker compose down
echo "Healthcare Big Data stack stopped. Persistent Docker volumes were kept."
