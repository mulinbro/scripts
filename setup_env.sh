#!/bin/bash

# =================================================================
# Script Name: setup_env.sh
# Description: Automated Node.js & Git Installer for Armbian
# Author: Expert AI Assistant
# =================================================================

# Exit on any individual command failure
set -e

# --- Professional Terminal Colors ---
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# --- Error Handling Function ---
error_exit() {
    echo -e "${RED}[ERROR] Line $1: $2${NC}" >&2
    exit 1
}

# Trap unexpected errors
trap 'error_exit $LINENO "An unexpected error occurred."' ERR

echo -e "${GREEN}===> Initializing Armbian Environment Setup...${NC}"

# 1. Update System Repositories
echo "Updating apt package index..."
sudo apt update || error_exit $LINENO "Failed to update apt repositories."

# 2. Install Git
echo "Installing Git..."
sudo apt install -y git || error_exit $LINENO "Git installation failed."

# 3. Install Node.js (Latest LTS via NodeSource)
# We use Node.js 20.x as the current stable professional standard
echo "Installing prerequisites for Node.js..."
sudo apt install -y ca-certificates curl gnupg || error_exit $LINENO "Failed to install dependencies."

echo "Configuring NodeSource repository..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg --yes || error_exit $LINENO "Failed to import GPG key."

NODE_MAJOR=20
echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_$NODE_MAJOR.x nodistro main" | sudo tee /etc/apt/sources.list.d/nodesource.list || error_exit $LINENO "Failed to create source list."

echo "Installing Node.js..."
sudo apt update
sudo apt install nodejs -y || error_exit $LINENO "Node.js installation failed."

# 4. Verification Section
echo -e "${GREEN}===> Verifying Installations:${NC}"
GIT_VER=$(git --version)
NODE_VER=$(node -v)
NPM_VER=$(npm -v)

echo -e "Git Version: $GIT_VER"
echo -e "Node Version: $NODE_VER"
echo -e "NPM Version: $NPM_VER"

echo -e "${GREEN}===> Setup Completed Successfully!${NC}"
