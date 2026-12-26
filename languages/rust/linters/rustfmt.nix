{
  config,
  lib,
  pkgs,
  ...
}:
let
  cargo = import ../shared/cargo.nix { inherit config lib pkgs; };
in
{
  git-hooks.hooks.rustfmt = cargo {
    name = "rustfmt";
    stage = "pre-commit";
    files = "\\.rs$";
    text = "cargo fmt --all";
  };
}
