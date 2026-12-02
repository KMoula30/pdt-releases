# The root file of the public repository: there, this folder's other files are under nix/.
{
  description = "PDT for NixOS: the overlay that adds pkgs.pdt";

  # No inputs: the overlay builds pdt with the nixpkgs of the system that uses it.
  outputs = _: {
    overlays.default = import ./nix/overlay.nix;
  };
}
