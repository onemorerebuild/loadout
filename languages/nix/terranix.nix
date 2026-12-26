{ lib, pkgs, ... }:
{
  packages = [
    pkgs.opentofu
    pkgs.terranix
    # Without this it needs a nixpkgs of the machine itself.
    (lib.hiPrio (
      pkgs.writeShellScriptBin "terranix" ''exec ${pkgs.terranix}/bin/terranix --pkgs ${pkgs.path} "$@"''
    ))
  ];
}
