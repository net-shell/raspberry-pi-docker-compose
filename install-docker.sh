#!/usr/bin/env bash
# Install Docker Engine + Compose plugin from Docker's official apt repository.
# Target: Debian 13 (trixie), arm64 (Raspberry Pi).
set -euo pipefail

echo "==> Installing prerequisites"
sudo apt-get update
sudo apt-get install -y ca-certificates curl

echo "==> Adding Docker's official GPG key"
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

echo "==> Adding Docker apt repository"
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "${VERSION_CODENAME}") stable" \
  | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "==> Installing Docker Engine, CLI, containerd, buildx and Compose plugin"
sudo apt-get update
sudo apt-get install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

echo "==> Adding user '$USER' to the docker group (run without sudo)"
sudo usermod -aG docker "$USER"

echo
echo "==> Versions:"
docker --version
docker compose version

echo
echo "Done. Log out and back in (or run 'newgrp docker') for group membership to take effect."
