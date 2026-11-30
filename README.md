# PDT

PDT is a toolkit for the design and simulation of electric motors, drive units and battery packs.

This repository holds the install files of PDT, its terms and its licences. It holds no source code.

**You need the PDT password.** The program files are encrypted. PDT asks for the password once, at its first start and after an update. The publisher sends the password to you separately. Without it, the files cannot be used.

**The packages are not signed yet.** Signing comes in a later release. Check a file with its checksum (see "Check a file").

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
curl -fLO https://github.com/KMoula30/pdt-releases/releases/download/v2.0.0/pdt-2.0.0-1-x86_64.pkg.tar.zst
sudo pacman -U ./pdt-2.0.0-1-x86_64.pkg.tar.zst
```

If pacman asks which package gives `org.freedesktop.secrets`, choose `gnome-keyring` (on KDE Plasma: `kwallet`).

**Start.** Choose "PDT" in the application menu, or run `pdt` in a terminal. The first start asks for the password and installs the program in your home folder (`~/.local/share/pdt`, about 1.9 GB). This takes about a minute. Then your default browser opens PDT. PDT stops by itself 10 minutes after you close its last browser tab, unless a job runs. File, Quit PDT stops it at once.

**Update.** `sudo pacman -Syu`. The next start of PDT asks for the password once and updates the program in your home folder. Your data in `~/.pdt` stays.

**Remove.** `sudo pacman -R pdt` removes the system files. Then each user removes the copy in the home folder with `~/.local/bin/pdt-uninstall`. Your data stays in `~/.pdt` (results, settings, the local database). To delete it too: `rm -rf ~/.pdt`.

**Your desktop.** PDT keeps passwords in your desktop's keyring and opens files with your desktop's file dialogs. The package installs both services. On Hyprland, make sure the keyring starts with your session (`gnome-keyring-daemon`).

## Windows, Ubuntu and Fedora

Coming in the next releases.

## The database

PDT keeps the metrics of every result in a PostgreSQL database. On the first start you choose one of two ways:

- **Install PostgreSQL on this PC.** PDT sets up its own server. It runs only while PDT runs and accepts connections from this PC only.
- **Connect to a server**, for example a PostgreSQL server of your team.

To change this later, use App Settings, Databases. PDT keeps the database password in your keyring, never in a file.

## When a start fails

A start from the menu that fails shows a notification that names a log file. Send that file and:

- the output of `pdt` started in a terminal;
- the newest files in `~/.pdt/logs`;
- the output of `cat /etc/os-release; echo $XDG_CURRENT_DESKTOP`.

Do not send `~/.pdt/pdt_config.yaml` without looking at it first: it names your servers. It holds no passwords.

## Check a file

Each release has a file `SHA256SUMS`. In the folder with the downloaded files:

```
sha256sum -c --ignore-missing SHA256SUMS
```

Each file you downloaded must show `OK`.

## Third-party software

PDT contains third-party software. Each part keeps its own licence. The list is in [licences/linux/NOTICES.txt](licences/linux/NOTICES.txt), with each licence text in the folder of the same name. After the install, the same files are in `/usr/share/licenses/pdt`.

Some of these licences (the GNU LGPL and GPL, the MPL) ask that their source code is given with the program. That source code, exactly as its authors publish it, is the file `pdt-<version>-linux-x86_64-third-party-sources.tar` of each release. Its `SOURCES.txt` lists each archive with its address and checksum. These files are not encrypted.

You may replace any third-party library with a version you changed or built yourself that keeps the same interface, and you may change and debug it for your own use.

## Terms of use

PDT is owned by Konstantinos Moulakis, CEO of MagMotor Engineering L.P. The full terms are in [TERMS.txt](TERMS.txt). In short:

- You may install and use PDT for evaluation and for the internal work of your organisation.
- You may not give PDT, or a copy of it, to anyone outside your organisation without the owner's written permission.
- PDT comes without a warranty and without liability.
- The third-party parts keep their own licences. These terms do not limit the rights those licences give you.
