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
  # Finds dependencies and files that nothing uses.
  git-hooks.hooks.shear = cargo {
    name = "shear";
    packages = [ pkgs.cargo-shear ];
    files = "(\\.rs|Cargo\\.toml)$";
    text = "cargo shear --locked --deny-warnings";
  };
}
