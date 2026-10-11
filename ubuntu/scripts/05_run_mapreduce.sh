#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Running Hadoop Streaming MapReduce..."
docker compose exec namenode bash -lc '/project/scripts/run_mapreduce.sh'
