#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Loading analytics/patient documents into MongoDB..."
docker compose --profile tools run --rm mongo-loader
