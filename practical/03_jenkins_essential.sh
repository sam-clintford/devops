#!/bin/bash

set -e

############################################
# JENKINS PRACTICAL HELPER SCRIPT
# Purpose: Prepare & verify Jenkins for lab
# UI-based job creation will be done manually
############################################

echo "===== Jenkins Practical Helper Started ====="

############################################
# 1. Verify Java (Required by Jenkins)
############################################

java -version # verification

############################################
# 2. Verify Jenkins Service
############################################

sudo systemctl is-active jenkins # verification

############################################
# 3. Show Jenkins Service Status
############################################

sudo systemctl status jenkins --no-pager

############################################
# 4. Verify Jenkins Port (8080)
############################################

sudo ss -lntp | grep 8080 # verification

############################################
# 5. Print Jenkins Access URL
############################################

echo "--------------------------------------------------"
echo "Jenkins URL:"
echo "http://localhost:8080"
echo "--------------------------------------------------"

############################################
# 6. Print Initial Admin Password
############################################

echo "Initial Jenkins Admin Password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword # verification
echo "--------------------------------------------------"

############################################
# 7. Verify Jenkins Version
############################################

jenkins --version # verification

############################################
# 8. Prepare a Sample Workspace Directory
# (Optional but useful for freestyle jobs)
############################################

WORKSPACE_DIR=~/jenkins_exam_workspace
mkdir -p "$WORKSPACE_DIR"
cd "$WORKSPACE_DIR"

echo "Sample workspace created at:"
pwd # verification

############################################
# END
############################################

echo "Jenkins Practical Helper Successfully Finished."
