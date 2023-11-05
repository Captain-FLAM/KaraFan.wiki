#!/bin/sh

PYTHON="python3.11"

# Check for execution rights
if [ "$EUID" -ne 0 ]; then
    echo "This script requires administrator privileges. Run it with sudo."
    exit 1
fi

# Check if Python 3.11 is installed, if not, install it
if ! command -v "$PYTHON" &> /dev/null; then
    apt update
    apt install -y "$PYTHON"
fi

# Check if curl is installed, if not, install it
if ! command -v curl &> /dev/null; then
    apt update
    apt install -y curl
fi

# Download Setup.py
curl -o Setup.py https://github.com/Captain-FLAM/KaraFan/wiki/Data/Setup.py

# Replace owner of Setup.py to Current User
chown "$SUDO_USER" Setup.py
