#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Pi Assistant - Setup All-in-One cho Raspberry Pi 3 Model B + Display v1.1
# Hệ điều hành yêu cầu: Raspberry Pi OS Lite (64-bit, Bookworm)
# ==============================================================================

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ARCH="$(dpkg --print-architecture)"

echo "=== [1/6] Kiem tra he thong & cap nhat goi ==="
sudo apt-get update
sudo apt-get upgrade -y
sudo apt-get install -y curl git ca-certificates jq zram-tools

echo "=== [2/6] Bat ZRAM (toi uu cho Pi 3B 1GB RAM) ==="
if swapon --show 2>/dev/null | grep -q "zram"; then
  echo "ZRAM da duoc he thong bat san (Raspberry Pi OS mac dinh), bo qua zramswap."
  sudo systemctl disable --now zramswap 2>/dev/null || true
elif [ -f /etc/default/zramswap ]; then
  sudo tee /etc/default/zramswap > /dev/null << 'EOF'
ALGO=zstd
PERCENT=100
PRIORITY=100
EOF
  sudo systemctl enable zramswap || true
  sudo systemctl restart zramswap || echo "Canh bao: khong khoi dong duoc zramswap, tiep tuc cac buoc sau..."
fi

echo "=== [3/6] Toi uu /boot/firmware/config.txt cho Pi Display v1.1 ==="
CONFIG_FILE="/boot/firmware/config.txt"
[ ! -f "$CONFIG_FILE" ] && CONFIG_FILE="/boot/config.txt"

if [ -f "$CONFIG_FILE" ]; then
  grep -q "^gpu_mem=" "$CONFIG_FILE" || echo "gpu_mem=128" | sudo tee -a "$CONFIG_FILE" > /dev/null
  # Bo comment dong duoi neu man hinh bi nguoc 180 do:
  # grep -q "^lcd_rotate=" "$CONFIG_FILE" || echo "lcd_rotate=2" | sudo tee -a "$CONFIG_FILE" > /dev/null
fi

echo "=== [4/6] Cai dat Docker & khoi chay Home Assistant + Mosquitto ==="
if ! command -v docker &> /dev/null; then
  curl -fsSL https://get.docker.com | sh
  sudo usermod -aG docker "$USER"
fi

mkdir -p "$REPO_DIR/ha_config" "$REPO_DIR/mosquitto/config" "$REPO_DIR/mosquitto/data" "$REPO_DIR/mosquitto/log"

if [ ! -f "$REPO_DIR/mosquitto/config/mosquitto.conf" ]; then
  cat > "$REPO_DIR/mosquitto/config/mosquitto.conf" << 'EOF'
listener 1883
allow_anonymous true
persistence true
persistence_location /mosquitto/data/
EOF
fi

cd "$REPO_DIR"
sudo docker compose up -d

echo "=== [5/6] Cai dat TouchKio (Kiosk UI 800x480) ==="
TOUCHKIO_URL=$(curl -fsSL https://api.github.com/repos/leukipp/touchkio/releases/latest \
  | jq -r --arg arch "$ARCH" '.assets[] | select(.name | test("_" + $arch + "\\.deb$")) | .browser_download_url' \
  | head -n 1)

if [ -n "$TOUCHKIO_URL" ] && [ "$TOUCHKIO_URL" != "null" ]; then
  TMP_DEB="/tmp/touchkio.deb"
  curl -fsSL -o "$TMP_DEB" "$TOUCHKIO_URL"
  sudo apt-get install -y "$TMP_DEB"
  rm -f "$TMP_DEB"
else
  echo "Khong tu dong tim thay goi .deb cho kien truc $ARCH."
  echo "Vui long tai thu cong tai: https://github.com/leukipp/touchkio/releases"
fi

echo "=== [6/6] Hoan tat! ==="
echo "1. Doi 2-3 phut de Home Assistant khoi dong lan dau tai: http://$(hostname -I | awk '{print $1}'):8123"
echo "2. Cai HACS + Mushroom, sau do dan file dashboards/pi_display_800x480.yaml"
echo "3. Khoi dong lai Pi: sudo reboot"
echo "4. Sau khi reboot, chay 'touchkio' de nhap URL http://localhost:8123 va luu cau hinh Kiosk."
