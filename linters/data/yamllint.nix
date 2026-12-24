{ config, lib, ... }:
let
  own = import ../own.nix { inherit config lib; } [
    ".yamllint"
    ".yamllint.yaml"
    ".yamllint.yml"
  ];
in
{
  git-hooks.hooks.yamllint = {
    enable = true;
    stages = [ "pre-commit" ];
    settings.configuration = lib.mkIf (own == null) (
      lib.mkDefault ''
        extends: relaxed
        rules:
          line-length: disable
      ''
    );
  };
}
