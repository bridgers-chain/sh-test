#!/bin/bash

REPO_URL="https://github.com/bridgers-chain/sh-test.git"
REPO_DIR="sh-test"

# TODO: Check Git installation Status

# Step 1: Clone or update the repository
if [ -d "$REPO_DIR/.git" ]; then
    echo "[+] Repository exists. Pulling latest changes..."
    cd "$REPO_DIR" && git pull
else
    echo "[+] Cloning repository..."
    git clone "$REPO_URL" "$REPO_DIR"
    cd "$REPO_DIR" || { echo "Failed to enter directory"; exit 1; }
fi

# Prepare logs directory
mkdir -p logs

# Step 2: Make scripts executable
echo "[+] Granting execution permissions..."
chmod +x setup.sh

# Step 3: Run setup.sh
echo "[+] Running setup.sh..."
./setup.sh