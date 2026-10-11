#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Generating synthetic healthcare data..."
docker compose --profile tools run --rm generator
ls -lh data/
