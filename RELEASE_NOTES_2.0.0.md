# PDT 2.0.0

The first release of PDT as an installed program, for Windows 10 and 11, for Arch Linux and the systems built on it, for Ubuntu, for Fedora and for NixOS.

## What is in this release

- **The whole design chain** in one app: motor template, FEA, dynamic (dq) model, eDrive maps, inverter, gearbox, drive unit, robot joint and maneuver, battery cell and battery pack.
- **Structural check** of the rotor at speed (CalculiX ships with PDT).
- **Design Selection**: compare, filter and rank the designs of a stage.
- **Optimization**: define a study, run it on this PC, watch it, and use its designs.
- **Windows:** the installer `PDT_2.0.0_x64-setup.exe`. It installs for your user account without admin rights and without a question, also silently (`/S`). The program files are encrypted: PDT asks for the password at its first start, in a window with a "Show password" box. On the first start PDT can install PostgreSQL as a Windows service.
- **Arch Linux:** the package `pdt-2.0.0-2-x86_64.pkg.tar.zst`, also in the pacman repository of this project (see the README). The program files are encrypted: PDT asks for the password at its first start, in a window with an eye button that shows what you type. Package release 2.0.0-2 (2026-12-01) also makes the structural check of rotors with magnets seated in pockets much faster. PDT runs in your browser and can set up its own PostgreSQL server.
- **Ubuntu 22.04, 24.04 and 26.04:** the package `pdt_2.0.0-1_amd64.deb`, also in the apt repository of this project (see the README). It holds the same program as the Arch package 2.0.0-2. The password window has a control that shows what you type (an eye button; on 22.04 a "Show passphrase" box). Its package release (`-1`) is counted apart from the Arch one.
- **Fedora 44 and 45:** the package `pdt-2.0.0-1.x86_64.rpm`, also in the dnf repository of this project (see the README). It holds the same program as the Arch package 2.0.0-2. The password window has an eye button that shows what you type. Its package release (`-1`) is counted apart from the Arch and Ubuntu ones.
- **NixOS 26.05 and 26.11:** the package `pdt` through the overlay of this repository (flake or `configuration.nix`, see the README): `environment.systemPackages = [ pkgs.pdt ];`. It installs the Arch package file `pdt-2.0.0-2-x86_64.pkg.tar.zst` of this release, checked against its sha256, and runs it in an FHS environment. No new file. The password window has an eye button that shows what you type.
- **The third-party sources:** `pdt-2.0.0-linux-x86_64-third-party-sources.tar` and `pdt-2.0.0-windows-x64-third-party-sources.tar`, the source code that the licences of the third-party parts ask for. Not encrypted.

## Known limits

- **The packages are not signed yet.** Check the files with `SHA256SUMS`. On Windows, SmartScreen warns about the installer: click More info, then Run anyway.
- **Cluster work from an installed app is refused.** Jobs and optimization runs run on this PC.
- **Robots:** PDT ships no robot data. Give your own robot folder in the Robot tab.
- **Windows:** the install folder path may be at most 89 characters long (the longest file path of the program must stay under the Windows limit of 260).
- **A browser without WebGL** (some virtual machines and remote desktops) cannot show the Optimization and Design Selection plots.

## Checksums

`SHA256SUMS` holds the checksum of each file of this release. The README explains how to check a file.
