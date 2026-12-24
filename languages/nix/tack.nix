{ pkgs, ... }:
{
  packages = [ pkgs.tack ];

  git-hooks.hooks.statix.settings.ignore = [ "**/.tack/default.nix" ];
}
