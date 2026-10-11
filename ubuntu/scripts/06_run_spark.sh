#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Running PySpark healthcare analytics..."
docker compose exec spark-master bash -lc '/project/scripts/run_spark.sh'
