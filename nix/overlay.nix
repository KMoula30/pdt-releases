# Adds pkgs.pdt. source.json names the Arch package file of the public release by its address
# and its sha256 (the line of SHA256SUMS of that release); release/arch/publish.sh writes it.
final: prev: {
  pdt = final.callPackage ./package.nix {
    src = final.fetchurl (final.lib.importJSON ./source.json);
  };
}
