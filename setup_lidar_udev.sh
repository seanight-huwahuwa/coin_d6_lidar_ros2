#!/bin/bash
# Setup script for CSPC LiDAR udev rule
# This creates a fixed device name /dev/ttyLIDAR for the CSPC M1CT_TOF LiDAR

echo "====================================="
echo "CSPC LiDAR udev Rule Setup"
echo "====================================="
echo ""

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then 
    echo "This script requires sudo privileges."
    echo "Please run: sudo ./setup_lidar_udev.sh"
    exit 1
fi

# Create udev rule file
echo "Creating udev rule file..."
cat > /etc/udev/rules.d/99-cspc-lidar.rules << 'EOF'
# CSPC LiDAR udev rule
# Creates symlink /dev/ttyLIDAR for CSPC LiDAR device
# Vendor ID: 1a86, Product ID: 7523
SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="7523", SYMLINK+="ttyLIDAR", MODE="0666"
EOF

# Reload udev rules
echo "Reloading udev rules..."
udevadm control --reload-rules
udevadm trigger

echo ""
echo "✓ Setup complete!"
echo ""
echo "To verify, run:"
echo "  ls -l /dev/ttyLIDAR"
echo ""
echo "The LiDAR should now be accessible at /dev/ttyLIDAR"
echo "You no longer need to run 'sudo chmod' after reconnecting USB."
echo ""
