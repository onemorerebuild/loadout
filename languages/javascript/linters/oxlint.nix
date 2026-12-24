{ lib, ... }:
{
  git-hooks.hooks.oxlint = {
    enable = true;
    stages = [ "pre-commit" ];
    settings.denyWarnings = lib.mkDefault true;
  };
}
