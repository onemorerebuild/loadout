{
  config,
  lib,
  pkgs,
  ...
}:
let
  own = import ../../../linters/own.nix { inherit config lib; } [ ".editorconfig" ];
in
{
  git-hooks.hooks.shfmt = {
    enable = true;
    stages = [ "pre-commit" ];
    # With any option about the layout, shfmt does not read .editorconfig.
    entry = lib.mkIf (own != null) "${lib.getExe pkgs.shfmt} --write --list";
    settings = {
      indent = lib.mkDefault 2;
      case-indent = lib.mkDefault true;
    };
  };
}
