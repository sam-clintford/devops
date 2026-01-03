#!/bin/bash

set -e

# remove existing aws cli installations to avoid conflicts
sudo apt remove --purge -y awscli || true
sudo rm -rf /usr/local/aws /usr/local/bin/aws ~/.aws || true

# update package index
sudo apt update -y

# install dependencies
sudo apt install -y curl unzip

# download aws cli v2
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

# unzip installer
unzip -o awscliv2.zip

# install aws cli
sudo ./aws/install --update

# cleanup installer files
rm -rf aws awscliv2.zip

# verification
aws --version # verification

echo "AWS CLI Setup Successfully Finished."
