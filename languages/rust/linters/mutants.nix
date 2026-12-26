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
  git-hooks.hooks.mutants = cargo {
    name = "mutants";
    packages = [
      pkgs.cargo-mutants
      pkgs.cargo-nextest
      pkgs.git
      pkgs.jq
    ];
    files = "\\.rs$";
    text = builtins.readFile ./mutants.sh;
  };
}
