#!/bin/bash

set -e

# remove existing jenkins installation and repo to avoid conflicts
sudo apt remove --purge -y jenkins || true
sudo rm -f /etc/apt/sources.list.d/jenkins.list
sudo rm -f /usr/share/keyrings/jenkins-keyring.asc
sudo rm -rf /var/lib/jenkins /var/cache/jenkins || true

# update package index
sudo apt update -y

# install java (required for jenkins)
sudo apt install -y openjdk-17-jdk

# verification
java -version # verification

# add jenkins official gpg key
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | \
sudo tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null

# add jenkins repository
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
https://pkg.jenkins.io/debian-stable binary/ | \
sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# update package index after adding jenkins repo
sudo apt update -y

# install jenkins
sudo apt install -y jenkins

# enable and start jenkins service
sudo systemctl enable jenkins
sudo systemctl start jenkins

# verification
systemctl is-active jenkins # verification
jenkins --version # verification

# show initial admin password (exam useful)
sudo cat /var/lib/jenkins/secrets/initialAdminPassword || true

echo "Jenkins Setup Successfully Finished."
