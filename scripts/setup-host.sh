#!/usr/bin/env bash

# =================================================================
# HOST OS INITIALIZATION SCRIPT FOR ENTERPRISE AI STACK
# System Requirements: Ubuntu 22.04 LTS / 24.04 LTS
# =================================================================

set -euo pipefail

echo "=================================================="
echo " 🚀 Initializing Host Environment for AI Stack..."
echo "=================================================="

# 1. Ensure script is run with sudo
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run this script with sudo: sudo ./scripts/setup-host.sh"
  exit 1
fi

# 2. Update System & Install Core Utilities
echo "📦 Updating APT package index..."
apt-get update -qq
apt-get install -y -qq curl git ufw jq net-tools > /dev/null

# 3. Disable systemd-resolved DNS stub listener to free Port 53 for DNSmasq
echo "🔧 Configuring systemd-resolved for DNSmasq compatibility (Port 53)..."
if [ -f /etc/systemd/resolved.conf ]; then
    sed -i 's/#DNSStubListener=yes/DNSStubListener=no/' /etc/systemd/resolved.conf
    sed -i 's/DNSStubListener=yes/DNSStubListener=no/' /etc/systemd/resolved.conf
    systemctl restart systemd-resolved
    echo "  ✅ Port 53 released from systemd-resolved."
fi

# 4. Configure UFW Firewall Security
echo "🛡️ Setting up UFW Firewall Security Policies..."
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp comment 'SSH Access'
ufw allow 80/tcp comment 'HTTP Proxy'
ufw allow 443/tcp comment 'HTTPS Proxy'
ufw allow 51820/udp comment 'WireGuard VPN'

# Enable Firewall if not already active
echo "y" | ufw enable || true
echo "  ✅ Firewall configured. Backend ports (3008, 11434, 20128) are protected."

# 5. Create Storage Directories
echo "📁 Creating persistent volume directories..."
mkdir -p data/npm/data data/npm/letsencrypt data/webui data/ollama data/omniroute config/dnsmasq config/nginx

echo "=================================================="
echo " 🎉 Host Environment Setup Complete!"
echo " Next step: Fill .env file and run 'docker compose up -d'"
echo "=================================================="
