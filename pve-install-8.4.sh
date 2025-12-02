#!/bin/bash
# Proxmox VE 8.4 installation script for Debian 12 Bookworm
# Run as root (sudo su)

set -e

echo ">>> Updating system..."
apt update && apt -y upgrade

echo ">>> Installing prerequisites..."
apt -y install wget gnupg lsb-release apt-transport-https

echo ">>> Adding Proxmox VE repository..."
echo "deb http://download.proxmox.com/debian/pve bookworm pve-no-subscription" \
    > /etc/apt/sources.list.d/pve-install-repo.list

echo ">>> Adding Proxmox VE GPG key..."
wget -qO- https://enterprise.proxmox.com/debian/proxmox-release-bookworm.gpg \
    | tee /etc/apt/trusted.gpg.d/proxmox-release-bookworm.gpg > /dev/null

echo ">>> Updating package lists..."
apt update

echo ">>> Installing Proxmox VE kernel..."
apt -y install proxmox-ve postfix open-iscsi

echo ">>> Removing default Debian kernel (optional but recommended)..."
apt -y remove linux-image-amd64 'linux-image-6.*-amd64'

echo ">>> Cleaning up..."
apt -y autoremove
apt -y clean

echo ">>> Installation complete!"
echo "Reboot your system, then access Proxmox VE at: https://<your-server-ip>:8006"
