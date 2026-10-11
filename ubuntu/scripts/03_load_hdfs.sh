#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Creating HDFS directories..."
docker compose exec namenode bash -lc '/project/scripts/initialize_hdfs.sh'
echo "Loading healthcare files into HDFS..."
docker compose exec namenode bash -lc '/project/scripts/load_hdfs.sh'
