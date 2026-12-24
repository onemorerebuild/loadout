{ pkgs, ... }:
{
  packages = [ pkgs.tack ];

  # Written by tack.
  git-hooks.hooks.statix.settings.ignore = [ "**/.tack/default.nix" ];
}
