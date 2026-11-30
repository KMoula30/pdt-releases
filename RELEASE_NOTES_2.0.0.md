# PDT 2.0.0 (release candidate)

The first release of PDT as an installed program. This release candidate serves Arch Linux and the systems built on it. Windows, Ubuntu and Fedora follow.

## What is in this release

- **The whole design chain** in one app: motor template, FEA, dynamic (dq) model, eDrive maps, inverter, gearbox, drive unit, robot joint and maneuver, battery cell and battery pack.
- **Structural check** of the rotor at speed (CalculiX ships with PDT).
- **Design Selection**: compare, filter and rank the designs of a stage.
- **Optimization**: define a study, run it on this PC, watch it, and use its designs.
- **Arch Linux:** the package `pdt-2.0.0-1-x86_64.pkg.tar.zst`, also in the pacman repository of this project (see the README). The program files are encrypted: PDT asks for the password at its first start. PDT runs in your browser and can set up its own PostgreSQL server.
- **The third-party sources:** `pdt-2.0.0-linux-x86_64-third-party-sources.tar`, the source code that the licences of the third-party parts ask for. Not encrypted.

## Known limits

- **The packages are not signed yet.** Check the files with `SHA256SUMS`.
- **Cluster work from an installed app is refused.** Jobs and optimization runs run on this PC.
- **Robots:** PDT ships no robot data. Give your own robot folder in the Robot tab.
- **A browser without WebGL** (some virtual machines and remote desktops) cannot show the Optimization and Design Selection plots.

## Checksums

`SHA256SUMS` holds the checksum of each file of this release. The README explains how to check a file.
