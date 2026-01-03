#!/bin/bash

set -e

# remove existing terraform installations to avoid conflicts
sudo rm -f /usr/local/bin/terraform
sudo rm -rf /tmp/terraform* || true

# update package index
sudo apt update -y

# install required dependencies
sudo apt install -y curl unzip

# download terraform (latest stable)
TERRAFORM_VERSION=1.6.6
ARCH=$(uname -m)

if [ "$ARCH" = "x86_64" ]; then
  TF_ARCH=amd64
elif [ "$ARCH" = "aarch64" ]; then
  TF_ARCH=arm64
else
  echo "Unsupported architecture: $ARCH"
  exit 1
fi

curl -fsSL https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_${TF_ARCH}.zip -o /tmp/terraform.zip

# unzip terraform binary
unzip -o /tmp/terraform.zip -d /tmp

# install terraform
sudo mv /tmp/terraform /usr/local/bin/
sudo chmod +x /usr/local/bin/terraform

# cleanup
rm -rf /tmp/terraform /tmp/terraform.zip

# verification
terraform -version # verification

echo "Terraform Setup Successfully Finished."
