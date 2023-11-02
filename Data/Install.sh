#!/bin/sh

PYTHON="python3.11"

# Check for execution rights
if [ "$EUID" -ne 0 ]; then
    echo "This script requires administrator privileges. Run it with sudo."
    exit 1
fi

# Check if curl is installed, if not, install it
if ! command -v curl &> /dev/null; then
    apt update
    apt install -y curl
fi

# Check if Python 3.11 is installed, if not, install it
if ! command -v "$PYTHON" &> /dev/null; then
    apt update
    apt install -y "$PYTHON"
fi

# Download Setup.py if it doesn't exist
if [ ! -f "Setup.py" ]; then
    curl -o Setup.py https://github.com/Captain-FLAM/KaraFan/wiki/Data/Setup.py
fi

# Install KaraFan
"$PYTHON" Setup.py
