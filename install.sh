#!/bin/sh
# Ivy: start receiving Ivy's updates (for Ivy systems installed before Ivy's packages existed).
# Run in Terminal:  curl -fsSL https://maksovnik.github.io/ivy-updates/install.sh | sudo sh
set -e
[ "$(id -u)" = 0 ] || { echo "Please run it with sudo."; exit 1; }
M=""
case "$(cat /sys/class/dmi/id/product_name 2>/dev/null)" in
  iMac11,2) M=imac2010 ;;
  iMac13,1) M=imac2012 ;;
esac
if [ -z "$M" ]; then
  if grep -q "2010" /etc/xdg/ivy/model 2>/dev/null; then M=imac2010
  elif grep -q "2012" /etc/xdg/ivy/model 2>/dev/null; then M=imac2012
  else echo "Sorry, this Mac model isn't one Ivy knows."; exit 1; fi
fi
echo "Setting up Ivy updates for: $M"
curl -fsSL https://maksovnik.github.io/ivy-updates/ivy-archive-keyring.gpg -o /usr/share/keyrings/ivy-archive-keyring.gpg
cat > /etc/apt/sources.list.d/ivy.sources <<'SRC'
Types: deb
URIs: https://maksovnik.github.io/ivy-updates
Suites: stable
Components: main
Signed-By: /usr/share/keyrings/ivy-archive-keyring.gpg
SRC
apt-get update -q
DEBIAN_FRONTEND=noninteractive apt-get install -y ivy-desktop "ivy-$M"
echo
echo "Done. Ivy will now update itself. Restart the computer to use the new version."
