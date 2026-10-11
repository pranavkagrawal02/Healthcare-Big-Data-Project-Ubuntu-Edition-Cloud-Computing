#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Running Hive table creation and analytics..."
docker compose exec hive bash -lc '/project/scripts/run_hive.sh'
