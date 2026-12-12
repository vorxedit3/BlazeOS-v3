#!/usr/bin/env bash
# One-time setup for BlazeOS on Debian/Ubuntu: installs Node, Chromium (real browser),
# Wine + virtual display tools (run .exe inside BlazeOS) and cloudflared (public link).
set -e
SUDO=""; [ "$(id -u)" = 0 ] || SUDO="sudo"
$SUDO apt-get update
$SUDO apt-get install -y nodejs git curl wget xvfb xdotool ffmpeg openbox x11-xserver-utils wine
$SUDO apt-get install -y chromium || $SUDO apt-get install -y chromium-browser || echo "Chromium could not be installed from apt on this system."
if ! command -v cloudflared >/dev/null 2>&1; then
  ARCH=$(dpkg --print-architecture)
  curl -L --output /tmp/cloudflared.deb "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-${ARCH}.deb"
  $SUDO dpkg -i /tmp/cloudflared.deb
fi
echo "Setup finished. Start BlazeOS with: ./start-public.sh"
