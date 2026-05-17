# Official homepage: https://www.hacs.xyz/docs/use/download/download/
#!/bin/bash
# install-hacs.sh: Installs HACS in the running Home Assistant Docker container
# Usage: ./install-hacs.sh

set -e

CONTAINER="homeassistant"

# Check if the container is running
if ! docker ps --format '{{.Names}}' | grep -q "^$CONTAINER$"; then
  echo "Error: Container '$CONTAINER' is not running."
  exit 1
fi

echo "Installing HACS in container: $CONTAINER"
docker exec -it "$CONTAINER" bash -c "wget -O - https://get.hacs.xyz | bash -"

echo "Restarting Home Assistant container: $CONTAINER"
read -p "Do you want to restart the Home Assistant container now? (y/n): " confirm
if [[ "$confirm" =~ ^[Yy]$ ]]; then
  echo "Restarting Home Assistant container: $CONTAINER"
  docker restart "$CONTAINER"
  echo "Home Assistant container restarted."
else
  echo "Skipped restarting the container. Please restart it manually for HACS to take effect."
fi

echo "HACS installation complete. Finish setup in the Home Assistant UI."
