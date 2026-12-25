{ config, lib, ... }:
let
  own = import ../own.nix { inherit config lib; } [
    ".markdownlint.jsonc"
    ".markdownlint.json"
    ".markdownlint.yaml"
    ".markdownlint.yml"
    ".markdownlintrc"
  ];
in
{
  git-hooks.hooks.markdownlint = {
    enable = true;
    stages = [ "pre-commit" ];
    # MD013 is the length of a line.
    settings.configuration = lib.mkIf (own == null) (lib.mkDefault { MD013 = false; });
  };
}
