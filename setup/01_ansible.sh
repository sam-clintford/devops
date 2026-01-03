#!/bin/bash

set -e

# remove existing ansible installations to avoid conflicts
sudo apt remove --purge -y ansible ansible-core || true
sudo rm -rf /etc/ansible || true

# update package index
sudo apt update -y

# install ansible
sudo apt install -y ansible

# verification
ansible --version # verification

echo "Ansible Setup Successfully Finished."
