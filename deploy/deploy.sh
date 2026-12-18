#!/usr/bin/env bash
# Upload the static site to the Azure server at /wonder-games/.
# Usage (from the repo root): bash deploy/deploy.sh
set -euo pipefail
HOST=${HOST:-wonderjar@20.168.120.39}
tar -czf - index.html | ssh -o BatchMode=yes "$HOST" 'rm -rf /opt/wonder-games/web.new && mkdir -p /opt/wonder-games/web.new && tar -xzf - -C /opt/wonder-games/web.new && rm -rf /opt/wonder-games/web && mv /opt/wonder-games/web.new /opt/wonder-games/web'
echo "Deployed: https://wonderjars1.westus3.cloudapp.azure.com/wonder-games/"
