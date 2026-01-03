#!/bin/bash

set -e

# remove existing docker-related packages to avoid conflicts
sudo apt remove -y \
docker.io docker-compose docker-compose-v2 docker-doc \
podman-docker containerd runc || true

# remove old docker data and repositories
sudo rm -rf /var/lib/docker /var/lib/containerd || true
sudo rm -f /etc/apt/sources.list.d/docker.list
sudo rm -f /etc/apt/sources.list.d/docker.sources
sudo rm -rf /etc/apt/keyrings/docker.asc

# update package index
sudo apt update -y

# install required dependencies
sudo apt install -y ca-certificates curl

# set up docker apt keyring
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# force docker repo to jammy (docker does not yet support noble)
DOCKER_SUITE=jammy

# add docker repository
sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: ${DOCKER_SUITE}
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

# update package index again after adding docker repo
sudo apt update -y

# install docker engine and related components
sudo apt install -y \
docker-ce docker-ce-cli containerd.io \
docker-buildx-plugin docker-compose-plugin

# enable and start docker service
sudo systemctl enable docker
sudo systemctl start docker

# verification
docker --version # verification
sudo systemctl is-active docker # verification
sudo docker run hello-world # verification

echo "Docker Setup Successfully Finished."
