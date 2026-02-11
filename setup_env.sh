#!/bin/bash

# =================================================================
# Script Name: setup_env_v22.sh
# Version: 2.0 (Targeting Node.js v22+)
# Description: Professional installer for Armbian (ARM/Debian)
# =================================================================

# Exit immediately if a command exits with a non-zero status
set -e

# --- Terminal Styling ---
BOLD='\033[1m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# --- Error Handling Logic ---
# $1: Line number, $2: Custom error message
error_handler() {
    echo -e "${RED}[ERROR] at line $1: $2${NC}" >&2
    exit 1
}

# Trap unexpected signals
trap 'error_handler $LINENO "Script interrupted or failed unexpectedly."' ERR

echo -e "${BOLD}${GREEN}===> Starting Professional Environment Setup (Node.js v22)${NC}"

# 1. System Synchronization
echo "Step 1: Updating apt repositories..."
sudo apt update -y || error_handler $LINENO "Failed to sync repositories."

# 2. Dependency Injection
# build-essential is critical for npm packages that need C++ compilation
echo "Step 2: Installing core dependencies (Git, Curl, Build Tools)..."
sudo apt install -y git curl ca-certificates gnupg build-essential || error_handler $LINENO "Dependency installation failed."

# 3. NodeSource Repository Setup for v22
echo "Step 3: Configuring NodeSource for Node.js v22..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg --yes || error_handler $LINENO "GPG key import failed."

# Define version variable for easy future updates
NODE_MAJOR=22
echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_$NODE_MAJOR.x nodistro main" | sudo tee /etc/apt/sources.list.d/nodesource.list || error_handler $LINENO "Failed to write source list."

# 4. Final Installation
echo "Step 4: Installing Node.js v$NODE_MAJOR..."
sudo apt update
sudo apt install -y nodejs || error_handler $LINENO "Node.js installation failed."

# 5. Verification & Health Check
echo -e "\n${BOLD}${GREEN}===> Installation Audit:${NC}"
echo -ne "Git:  " && git --version || echo "Not found"
echo -ne "Node: " && node -v || echo "Not found"
echo -ne "NPM:  " && npm -v || echo "Not found"

echo -e "\n${BOLD}${GREEN}SUCCESS: Environment is ready for development.${NC}"
