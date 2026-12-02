# PDT for NixOS, from the Arch package file of the public release (src). The package holds
# the program encrypted with one password, the starter (usr/bin/pdt), the menu entry, the icon,
# the terms and the licences. Nothing of it is changed here.
#
# The starter and the program it installs in the home folder are built for an ordinary Linux
# folder layout, so both run in an FHS environment (buildFHSEnv). The environment shows the
# encrypted program at /opt/pdt, the place the starter names, and gives the starter its tools:
# gpg and pinentry-qt (the password window), flock (one install at a time), notify-send (the
# messages of a start from the menu), xdg-open (the browser). zlib: the programs of PDT need
# libz.so.1.
#
# pdt-uninstall (in the home folder, written by the first start) runs the bundled Python of
# the home copy, which needs the same environment: the package's pdt-uninstall runs it there.
{
  lib,
  stdenvNoCC,
  buildFHSEnv,
  zstd,
  gnupg,
  pinentry-qt,
  util-linux,
  libnotify,
  xdg-utils,
  zlib,
  src,
}:

let
  # pdt-<version>-<release>-x86_64.pkg.tar.zst
  parts = builtins.match "pdt-([^-]+)-([0-9]+)-x86_64\\.pkg\\.tar\\.zst" src.name;
  version = builtins.elemAt parts 0;

  meta = {
    description = "Design and simulate electric motors, drive units and battery packs";
    homepage = "https://github.com/KMoula30/pdt-releases";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
  };

  files = stdenvNoCC.mkDerivation {
    pname = "pdt";
    name = "pdt-files-${version}";
    inherit version src meta;
    nativeBuildInputs = [ zstd ];
    dontUnpack = true;
    installPhase = ''
      runHook preInstall
      mkdir -p $out
      tar --zstd -xf $src -C $out opt usr
      runHook postInstall
    '';
  };

  env =
    command: runScript: extraInstallCommands:
    buildFHSEnv {
      pname = "pdt";
      name = "${command}-${version}";
      executableName = command;
      inherit version runScript extraInstallCommands;
      meta = meta // {
        mainProgram = command;
      };
      targetPkgs = _: [
        gnupg
        pinentry-qt
        util-linux
        libnotify
        xdg-utils
        zlib
      ];
      extraBuildCommands = ''
        mkdir -p $out/opt
        ln -s ${files}/opt/pdt $out/opt/pdt
      '';
    };

  # The install script of the home copy removes it when started under the name pdt-uninstall.
  uninstall = env "pdt-uninstall" ''"$HOME/.local/bin/pdt-uninstall"'' "";
in
env "pdt" "${files}/usr/bin/pdt" ''
  ln -s ${uninstall}/bin/pdt-uninstall $out/bin/pdt-uninstall
  install -Dm644 ${files}/usr/share/applications/pdt.desktop $out/share/applications/pdt.desktop
  substituteInPlace $out/share/applications/pdt.desktop \
    --replace-fail "Exec=pdt " "Exec=$out/bin/pdt "
  mkdir -p $out/share/icons $out/share/licenses
  ln -s ${files}/usr/share/icons/hicolor $out/share/icons/hicolor
  ln -s ${files}/usr/share/licenses/pdt $out/share/licenses/pdt
''
