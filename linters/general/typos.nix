{ config, lib, ... }:
let
  own = import ../own.nix { inherit config lib; } [
    "typos.toml"
    "_typos.toml"
    ".typos.toml"
  ];
in
{
  git-hooks.hooks.typos = {
    enable = true;
    stages = [ "pre-commit" ];
    settings.configPath = lib.mkIf (own != null) own;
  };
}
