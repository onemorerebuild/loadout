{ lib, ... }:
{
  git-hooks.hooks.clippy = {
    enable = true;
    stages = [ "pre-push" ];
    settings.denyWarnings = lib.mkDefault true;
  };
}
