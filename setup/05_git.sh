#!/bin/bash

set -e

# remove existing git installation to avoid conflicts
sudo apt remove --purge -y git || true

# update package index
sudo apt update -y

# install git
sudo apt install -y git

# verification
git --version # verification

echo "Git Setup Successfully Finished."
