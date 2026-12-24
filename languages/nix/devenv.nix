{ inputs, pkgs, ... }:
{
  languages.nix.enable = true;

  # A language server on trial, next to nixd. The linters stay the check.
  packages = [ inputs.nib.packages.${pkgs.stdenv.hostPlatform.system}.default ];
}
