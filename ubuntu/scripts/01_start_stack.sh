#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Starting Healthcare Big Data stack..."
docker compose up -d namenode datanode resourcemanager nodemanager hive spark-master spark-worker mongodb

echo
echo "Waiting 20 seconds for services to initialize..."
sleep 20
docker compose ps
