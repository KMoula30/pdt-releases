#!/bin/sh
# Add the PDT package repository to apt, on Ubuntu.
#
#     curl -fsSL https://raw.githubusercontent.com/KMoula30/pdt-releases/main/ubuntu/setup.sh | sudo sh
#     sudo apt install pdt
#
# It writes one line to /etc/apt/sources.list.d/pdt.list (a second run writes the same line
# again, so there is still one) and refreshes apt's package lists. Updates of PDT then come
# with sudo apt upgrade, like every other package.
#
# The PDT packages are not signed yet: [trusted=yes] lets apt accept this repository only
# without a signature. To remove the repository: sudo rm /etc/apt/sources.list.d/pdt.list

set -e
LINE='deb [trusted=yes] https://github.com/KMoula30/pdt-releases/releases/download/apt ./'
FILE=/etc/apt/sources.list.d/pdt.list

[ "$(id -u)" = 0 ] || { echo "PDT: run this as root (with sudo)." >&2; exit 1; }
command -v apt-get >/dev/null || { echo "PDT: this system has no apt." >&2; exit 1; }

printf '%s\n' "$LINE" > "$FILE"
echo "Wrote the PDT repository to $FILE."
apt-get update
echo "The PDT package list is ready. Install PDT with: sudo apt install pdt"
