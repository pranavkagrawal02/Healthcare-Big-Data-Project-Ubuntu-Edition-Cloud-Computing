#!/usr/bin/env bash
set -euo pipefail

echo "=== Healthcare Big Data: Docker installation ==="
if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
  echo "Docker and Docker Compose are already installed."
  docker --version
  docker compose version
  exit 0
fi

. /etc/os-release
if [[ "${ID:-}" != "ubuntu" ]]; then
  echo "ERROR: This script is intended for Ubuntu. Detected: ${PRETTY_NAME:-unknown}"
  exit 1
fi

sudo apt update
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources >/dev/null <<SRC
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: ${UBUNTU_CODENAME:-$VERSION_CODENAME}
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
SRC

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"

echo
echo "Docker installed. Verify with:"
echo "  docker --version"
echo "  docker compose version"
echo
echo "If 'docker' still requires sudo, log out and log in again, then continue."
