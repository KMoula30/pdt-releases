#!/bin/sh
# Add the PDT package repository to dnf, on Fedora.
#
#     curl -fsSL https://raw.githubusercontent.com/KMoula30/pdt-releases/main/fedora/setup.sh | sudo sh
#     sudo dnf install pdt
#
# It writes the file /etc/yum.repos.d/pdt.repo (a second run writes the same file again) and
# downloads the package list of this repository only. Updates of PDT then come with
# sudo dnf upgrade, like every other package.
#
# The PDT packages are not signed yet: gpgcheck=0 lets dnf accept packages without a
# signature from this repository only. dnf still checks each package against the checksum
# in the package list. skip_if_unavailable=1: when GitHub cannot be reached, the updates of
# the other repositories still run (this script itself stops when it cannot read the list).
# To remove the repository: sudo rm /etc/yum.repos.d/pdt.repo

set -e
FILE=/etc/yum.repos.d/pdt.repo

[ "$(id -u)" = 0 ] || { echo "PDT: run this as root (with sudo)." >&2; exit 1; }
command -v dnf >/dev/null || { echo "PDT: this system has no dnf." >&2; exit 1; }

cat > "$FILE" <<'EOF'
[pdt]
name=PDT
baseurl=https://raw.githubusercontent.com/KMoula30/pdt-releases/main/fedora
enabled=1
gpgcheck=0
repo_gpgcheck=0
skip_if_unavailable=1
EOF
echo "Wrote the PDT repository to $FILE."
dnf makecache --repo=pdt --setopt=pdt.skip_if_unavailable=0
echo "The PDT package list is ready. Install PDT with: sudo dnf install pdt"
