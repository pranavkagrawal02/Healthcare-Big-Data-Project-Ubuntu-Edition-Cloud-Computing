#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
echo "Starting Streamlit dashboard..."
docker compose up -d dashboard
sleep 5
echo "Dashboard: http://localhost:8501"
