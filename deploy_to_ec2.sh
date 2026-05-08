#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SERVER_IP="${SERVER_IP:-18.156.121.99}"
SERVER_USER="${SERVER_USER:-ec2-user}"

find_key() {
    find "$SCRIPT_DIR" -maxdepth 1 -type f -name '*.pem' | head -n 1
}

KEY_PATH="${1:-${KEY_PATH:-}}"

if [ -z "$KEY_PATH" ]; then
    KEY_PATH="$(find_key)"
fi

if [ -z "$KEY_PATH" ] || [ ! -f "$KEY_PATH" ]; then
    echo "PEM key not found. Put the .pem file in the project root or pass it as the first argument."
    echo "Example: ./deploy_to_ec2.sh ./your-keypair.pem"
    exit 1
fi

chmod 600 "$KEY_PATH"

echo "Uploading application files to $SERVER_USER@$SERVER_IP..."
scp -i "$KEY_PATH" -r \
    "$SCRIPT_DIR/index.php" \
    "$SCRIPT_DIR/about.php" \
    "$SCRIPT_DIR/contact.php" \
    "$SCRIPT_DIR/includes" \
    "$SCRIPT_DIR/assets" \
    "$SERVER_USER@$SERVER_IP:/tmp/php-website"

echo "Uploading nginx config and setup script..."
scp -i "$KEY_PATH" \
    "$SCRIPT_DIR/mywebsite.conf" \
    "$SCRIPT_DIR/setup_server.sh" \
    "$SERVER_USER@$SERVER_IP:/tmp"

echo "Running remote setup..."
ssh -i "$KEY_PATH" "$SERVER_USER@$SERVER_IP" "chmod +x /tmp/setup_server.sh && bash /tmp/setup_server.sh"

echo "Done. Website URL: http://$SERVER_IP/"
