# PDT

PDT is a toolkit for the design and simulation of electric motors, drive units and battery packs.

This repository holds the install files of PDT, its terms and its licences, and the Nix files that install PDT on NixOS. It holds no source code of PDT.

**You need the PDT password.** The program files are encrypted. PDT asks for the password once, at its first start and after an update. The publisher sends the password to you separately. Without it, the files cannot be used.

**The packages are not signed yet.** Signing comes in a later release. Check a file with its checksum (see "Check a file"). On NixOS, Nix does this check itself: it builds PDT only from the file whose sha256 is in this repository.

## Arch Linux (and systems built on it, such as Omarchy, EndeavourOS, Manjaro)

**Install with automatic updates (recommended).** Add the PDT package repository once, then install:

```
curl -fsSL https://raw.githubusercontent.com/KMoula30/pdt-releases/main/arch/setup.sh | sudo sh
sudo pacman -S pdt
```

The setup script adds this block to `/etc/pacman.conf`. You can also add it by hand:

```
[pdt]
SigLevel = Optional TrustAll
Server = https://github.com/KMoula30/pdt-releases/releases/download/arch
```

`SigLevel = Optional TrustAll` lets pacman accept the unsigned packages of this repository only.

**Install without the repository.** Download the package and install the file. Updates then do not come by themselves.

```
curl -fLO https://github.com/KMoula30/pdt-releases/releases/download/v2.1.0/pdt-2.1.0-1-x86_64.pkg.tar.zst
sudo pacman -U ./pdt-2.1.0-1-x86_64.pkg.tar.zst
```

If pacman asks which package gives `org.freedesktop.secrets`, choose `gnome-keyring` (on KDE Plasma: `kwallet`).

**Start.** Choose "PDT" in the application menu, or run `pdt` in a terminal. The first start asks for the password (click the eye button beside the field to see what you type) and installs the program in your home folder (`~/.local/share/pdt`, about 1.9 GB). This takes about a minute. Then your default browser opens PDT. PDT stops by itself 10 minutes after you close its last browser tab, unless a job runs. File, Quit PDT stops it at once.

**Update.** `sudo pacman -Syu`. The next start of PDT asks for the password once and updates the program in your home folder. Your data in `~/.pdt` stays.

**Remove.** `sudo pacman -R pdt` removes the system files. Then each user removes the copy in the home folder with `~/.local/bin/pdt-uninstall`. Your data stays in `~/.pdt` (results, settings, the local database). To delete it too: `rm -rf ~/.pdt`.

**Your desktop.** PDT keeps passwords in your desktop's keyring and opens files with your desktop's file dialogs. The package installs both services. On Hyprland, make sure the keyring starts with your session (`gnome-keyring-daemon`).

## Windows 10 and 11

**Download** `PDT_2.0.0_x64-setup.exe` and `SHA256SUMS` from the release [v2.0.0](https://github.com/KMoula30/pdt-releases/releases/tag/v2.0.0).

**Install.** Double-click the file. The installer is not signed yet, so Windows SmartScreen shows "Windows protected your PC". Click **More info**, then **Run anyway**. The installer asks for no password and needs no admin rights. It installs PDT for your user account in `%LOCALAPPDATA%\Programs\PDT` and adds "PDT" to the Start menu.

To install without any window, for example from a script:

```
PDT_2.0.0_x64-setup.exe /S
```

**Start.** Choose "PDT" in the Start menu. The first start asks for the password in a small window. Tick "Show password" to see what you type. PDT then unpacks the program next to the installed files (about 1.3 GB). This takes a minute or two. The first start of the program can take a few more minutes while the virus scanner checks the new files. Then the PDT window opens.

**Update.** Download and run the installer of the new version. It installs over the old one. The next start of PDT asks for the password once and replaces the program. Your settings and results in `%LOCALAPPDATA%\PDT` stay.

**Remove.** Settings, Apps, Installed apps, PDT, Uninstall. This removes the program and its unpacked copy. Your settings, results and logs stay in `%LOCALAPPDATA%\PDT`. To delete them too, delete that folder.

**What PDT needs.** Windows 10 (version 22H2) or Windows 11, 64-bit. The .NET Framework 4.8 and the Microsoft Edge WebView2 Runtime are part of these systems. If WebView2 is missing, the installer adds it.

## Ubuntu 22.04, 24.04 and 26.04

**Install.** Download the package and install the file. apt installs what PDT needs with it. Updates then do not come by themselves.

```
curl -fLO https://github.com/KMoula30/pdt-releases/releases/download/v2.1.0/pdt_2.1.0-1_amd64.deb
sudo apt install ./pdt_2.1.0-1_amd64.deb
```

**Install with automatic updates.** Add the PDT package repository once, then install:

```
curl -fsSL https://raw.githubusercontent.com/KMoula30/pdt-releases/main/ubuntu/setup.sh | sudo sh
sudo apt install pdt
```

If the system has no `curl`, install it first: `sudo apt install curl`.

The setup script writes one line to `/etc/apt/sources.list.d/pdt.list`. You can also add it by hand:

```
echo 'deb [trusted=yes] https://github.com/KMoula30/pdt-releases/releases/download/apt ./' | sudo tee /etc/apt/sources.list.d/pdt.list
sudo apt update
```

`[trusted=yes]` lets apt accept the unsigned packages of this repository only. To remove the repository: `sudo rm /etc/apt/sources.list.d/pdt.list`, then `sudo apt update`.

**Start.** Choose "PDT" in the application menu, or run `pdt` in a terminal. The first start asks for the password (click the eye button to see what you type; on Ubuntu 22.04 tick "Show passphrase") and installs the program in your home folder (`~/.local/share/pdt`, about 1.9 GB). This takes about a minute. Then your default browser opens PDT. PDT stops by itself 10 minutes after you close its last browser tab, unless a job runs. File, Quit PDT stops it at once.

**Update.** With the repository: `sudo apt update && sudo apt upgrade`. Without it: download and install the newer file as above. The next start of PDT asks for the password once and updates the program in your home folder. Your data in `~/.pdt` stays.

**Remove.** `sudo apt remove pdt` removes the system files. Then each user removes the copy in the home folder with `~/.local/bin/pdt-uninstall`. Your data stays in `~/.pdt` (results, settings, the local database). To delete it too: `rm -rf ~/.pdt`.

## Fedora 44 and 45

**Install.** Install the package file from its address. dnf downloads it and installs what PDT needs with it. Updates then do not come by themselves.

```
sudo dnf install https://github.com/KMoula30/pdt-releases/releases/download/v2.1.0/pdt-2.1.0-1.x86_64.rpm
```

**Install with automatic updates.** Add the PDT package repository once, then install:

```
curl -fsSL https://raw.githubusercontent.com/KMoula30/pdt-releases/main/fedora/setup.sh | sudo sh
sudo dnf install pdt
```

The setup script writes the file `/etc/yum.repos.d/pdt.repo`. You can also write it by hand:

```
printf '%s\n' '[pdt]' 'name=PDT' \
    'baseurl=https://raw.githubusercontent.com/KMoula30/pdt-releases/main/fedora' \
    'enabled=1' 'gpgcheck=0' 'repo_gpgcheck=0' 'skip_if_unavailable=1' | sudo tee /etc/yum.repos.d/pdt.repo
```

`gpgcheck=0` lets dnf accept the unsigned packages of this repository only. dnf still checks each package against the checksum in the package list of the repository. On each install and update dnf shows `Warning: skipped OpenPGP checks for 1 package from repository: pdt` (for the file address: `from repository: @commandline`). This is expected while the packages are not signed. `skip_if_unavailable=1` lets the updates of the other repositories run when GitHub cannot be reached. To remove the repository: `sudo rm /etc/yum.repos.d/pdt.repo`.

The Fedora Atomic desktops (Silverblue, Kinoite and the like) are not supported: they do not install packages with dnf.

**Start.** Choose "PDT" in the application menu, or run `pdt` in a terminal. The first start asks for the password (click the eye button to see what you type) and installs the program in your home folder (`~/.local/share/pdt`, about 1.9 GB). This takes about a minute. Then your default browser opens PDT. PDT stops by itself 10 minutes after you close its last browser tab, unless a job runs. File, Quit PDT stops it at once.

**Update.** With the repository: `sudo dnf upgrade --refresh`. Without it: install the newer file as above. The next start of PDT asks for the password once and updates the program in your home folder. Your data in `~/.pdt` stays.

**Remove.** `sudo dnf remove pdt` removes the system files. Then each user removes the copy in the home folder with `~/.local/bin/pdt-uninstall`. Your data stays in `~/.pdt` (results, settings, the local database). To delete it too: `rm -rf ~/.pdt`.

## NixOS 26.05 and 26.11

PDT is not in nixpkgs. This repository gives an overlay that adds the package `pdt` to `pkgs`. The package is the Arch package file of the release, which Nix downloads from its release address and checks against the sha256 in [nix/source.json](nix/source.json). A changed or damaged file stops the build. PDT's licence is not a free one, so the configuration allows it for `pdt` only. `x86_64-linux` only.

**Install, configuration that is a flake.** In `flake.nix`, add the input:

```nix
inputs.pdt.url = "github:KMoula30/pdt-releases";
```

Give `inputs` to your modules (for example `specialArgs = { inherit inputs; };` in `nixpkgs.lib.nixosSystem`). Then in the configuration:

```nix
nixpkgs.overlays = [ inputs.pdt.overlays.default ];
nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "pdt" ];
environment.systemPackages = [ pkgs.pdt ];
```

Then `sudo nixos-rebuild switch --flake .` in the folder of your configuration. The input has no inputs of its own: the package is built with the nixpkgs of your system.

**Install, configuration without flakes.** In `/etc/nixos/configuration.nix` (its first line must name `lib` and `pkgs`, for example `{ config, lib, pkgs, ... }:`):

```nix
nixpkgs.overlays = [ (import "${builtins.fetchTarball "https://github.com/KMoula30/pdt-releases/archive/main.tar.gz"}/nix/overlay.nix") ];
nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "pdt" ];
environment.systemPackages = [ pkgs.pdt ];
```

Then `sudo nixos-rebuild switch`. If your configuration already has an `allowUnfreePredicate`, add `"pdt"` to its list. Without the line, the rebuild stops with `Package 'pdt-2.1.0' ... has an unfree license ('unfree'), refusing to evaluate.`

**Start.** Choose "PDT" in the application menu, or run `pdt` in a terminal. The first start asks for the password (click the eye button to see what you type) and installs the program in your home folder (`~/.local/share/pdt`, about 1.9 GB). This takes about a minute. Then your default browser opens PDT. PDT stops by itself 10 minutes after you close its last browser tab, unless a job runs. File, Quit PDT stops it at once. PDT runs in a small sandbox (an FHS environment) that shows the folder layout its programs expect; your home folder, the display and the network are the normal ones.

**Update.** Flake: `nix flake update pdt`, then `sudo nixos-rebuild switch --flake .`. Without flakes: `sudo nixos-rebuild switch --option tarball-ttl 0` (Nix reads the repository again; without the option it uses a copy up to one hour old). The next start of PDT asks for the password once and updates the program in your home folder. Your data in `~/.pdt` stays. To go back, boot or switch to the previous generation.

**Remove.** First, each user removes the copy in the home folder with `pdt-uninstall` (the package gives this command). Then remove the lines and rebuild: this removes the system part. Your data stays in `~/.pdt` (results, settings, the local database). To delete it too: `rm -rf ~/.pdt`. If the package is gone already, `pdt-uninstall` cannot run (the programs of PDT need the sandbox of the package); remove the copy by hand: `rm -rf ~/.local/share/pdt ~/.local/bin/pdt-uninstall`.

## The database

PDT keeps the metrics of every result in a PostgreSQL database. On the first start you choose one of two ways:

- **Install PostgreSQL on this PC.** On Linux, PDT sets up its own server. It runs only while PDT runs and accepts connections from this PC only. On Windows, PDT downloads the PostgreSQL installer (about 370 MB) and installs PostgreSQL as a Windows service. Windows asks for admin rights once.
- **Connect to a server**, for example a PostgreSQL server of your team.

To change this later, use App Settings, Databases. PDT keeps the database password in your keyring, never in a file.

## When a start fails

**Windows.** A start that fails shows a message. Send that message and the newest files in `%LOCALAPPDATA%\PDT\logs` (in PDT: Help, Open the log folder).

**Linux.** A start from the menu that fails shows a notification that names a log file. Send that file and:

- the output of `pdt` started in a terminal;
- the newest files in `~/.pdt/logs`;
- the output of `cat /etc/os-release; echo $XDG_CURRENT_DESKTOP`.

Do not send `~/.pdt/pdt_config.yaml` (Windows: `%LOCALAPPDATA%\PDT\pdt_config.yaml`) without looking at it first: it names your servers. It holds no passwords.

## Check a file

Each release has a file `SHA256SUMS`. In the folder with the downloaded files:

```
sha256sum -c --ignore-missing SHA256SUMS
```

Each file you downloaded must show `OK`.

On Windows, in PowerShell, in the download folder:

```
(Get-FileHash .\PDT_2.0.0_x64-setup.exe).Hash.ToLower()
Select-String PDT_2.0.0_x64-setup.exe .\SHA256SUMS
```

The two lines must show the same checksum.

## Third-party software

PDT contains third-party software. Each part keeps its own licence. The list is in [licences/linux/NOTICES.txt](licences/linux/NOTICES.txt) for Linux and [licences/windows/NOTICES.txt](licences/windows/NOTICES.txt) for Windows, with each licence text in the folder of the same name. After the install, the same files are in `/usr/share/licenses/pdt` (Arch, Fedora), `/usr/share/doc/pdt` (Ubuntu), `share/licenses/pdt` of the package in the Nix store (NixOS: `$(dirname $(readlink -f $(command -v pdt)))/../share/licenses/pdt`) and `%LOCALAPPDATA%\Programs\PDT\licences` (Windows).

Some of these licences (the GNU LGPL and GPL, the MPL) ask that their source code is given with the program. That source code, exactly as its authors publish it, is the file `pdt-<version>-linux-x86_64-third-party-sources.tar` (Linux) and `pdt-<version>-windows-x64-third-party-sources.tar` (Windows) of each release. Its `SOURCES.txt` lists each archive with its address and checksum. These files are not encrypted.

You may replace any third-party library with a version you changed or built yourself that keeps the same interface, and you may change and debug it for your own use.

## Terms of use

PDT is owned by Konstantinos Moulakis, CEO of MagMotor Engineering L.P. The Gearbox stage of PDT is licensed to Konstantinos Moulakis by Efstratios Tsolakis, CEO of Versatom Technologies P.C. The full terms are in [TERMS.txt](TERMS.txt). In short:

- You may install and use PDT for evaluation and for the internal work of your organisation.
- You may not give PDT, or a copy of it, to anyone outside your organisation without the owner's written permission.
- PDT comes without a warranty and without liability.
- The third-party parts keep their own licences. These terms do not limit the rights those licences give you.
