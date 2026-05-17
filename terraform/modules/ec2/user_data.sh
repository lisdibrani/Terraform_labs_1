#!/bin/bash
set -e

echo "Initializing ${environment} environment..."

# Update system
apt-get update
apt-get upgrade -y

# Install essential tools
apt-get install -y \
    curl \
    wget \
    git \
    vim \
    htop \
    net-tools

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

# Add docker to sudo group
usermod -aG docker ubuntu

echo "Infrastructure initialization complete for ${environment}"
