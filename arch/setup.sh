#!/bin/sh
# Add the PDT package repository to pacman, on Arch Linux and the systems built on it.
#
#     curl -fsSL https://raw.githubusercontent.com/KMoula30/pdt-releases/main/arch/setup.sh | sudo sh
#     sudo pacman -S pdt
#
# It adds the [pdt] block to /etc/pacman.conf once (a second run changes nothing) and
# downloads the package list of that repository only. It does not refresh the other
# repositories, so it starts no partial system update. Updates of PDT then come with
# sudo pacman -Syu, like every other package.
#
# The PDT packages are not signed yet: the block accepts packages without a signature from
# this repository only.

set -e
SERVER=https://github.com/KMoula30/pdt-releases/releases/download/arch
CONF=/etc/pacman.conf

[ "$(id -u)" = 0 ] || { echo "PDT: run this as root (with sudo)." >&2; exit 1; }
command -v pacman-conf >/dev/null || { echo "PDT: this system has no pacman." >&2; exit 1; }

if grep -q '^\[pdt\]' "$CONF"; then
    echo "The [pdt] repository is in $CONF already."
else
    printf '\n[pdt]\nSigLevel = Optional TrustAll\nServer = %s\n' "$SERVER" >> "$CONF"
    echo "Added the [pdt] repository to $CONF."
fi

sync=$(pacman-conf DBPath)sync
mkdir -p "$sync"
curl -fsSL -o "$sync/pdt.db.part" "$SERVER/pdt.db"
mv "$sync/pdt.db.part" "$sync/pdt.db"
echo "The PDT package list is ready. Install PDT with: sudo pacman -S pdt"
