#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."

echo "=== Docker services ==="
docker compose ps

echo
echo "=== HDFS report ==="
docker compose exec namenode hdfs dfsadmin -report || true

echo
echo "=== YARN nodes ==="
docker compose exec resourcemanager yarn node -list || true

echo
echo "=== HDFS folders ==="
docker compose exec namenode hdfs dfs -ls -R /data/healthcare 2>/dev/null | head -80 || true

echo
echo "=== MongoDB ping ==="
docker compose exec mongodb mongosh --quiet -u healthadmin -p healthdemo --authenticationDatabase admin --eval 'db.adminCommand({ping:1})' || true

echo
echo "=== Web UIs ==="
echo "HDFS:    http://localhost:9870"
echo "YARN:    http://localhost:8088"
echo "Spark:   http://localhost:8080"
echo "Worker:  http://localhost:8081"
echo "Dashboard: http://localhost:8501"
