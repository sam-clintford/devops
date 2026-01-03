#!/bin/bash

set -e

############################################
# OLLAMA LOCAL LLM SETUP SCRIPT
# Purpose: Run a local LLM from terminal
# Model: Code-capable (llama3 / codellama)
############################################

# remove existing ollama installation if any
sudo systemctl stop ollama 2>/dev/null || true
sudo apt remove --purge -y ollama || true
sudo rm -rf /usr/local/bin/ollama /usr/share/ollama ~/.ollama || true

# update package index
sudo apt update -y

# install dependencies
sudo apt install -y curl

# install ollama
curl -fsSL https://ollama.com/install.sh | sh

# enable and start ollama service
sudo systemctl enable ollama
sudo systemctl start ollama

# verification
ollama --version # verification
sudo systemctl is-active ollama # verification

############################################
# Pull a code-capable model
# You can change model later if needed
############################################

# recommended models:
# - llama3 (general)
# - codellama (coding focused)

ollama pull llama3 # verification

echo "Ollama Local LLM Setup Successfully Finished."
