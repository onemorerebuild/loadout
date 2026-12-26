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
  # Refuses dependencies with a known leak, an unknown source or a license that is not in the list.
  git-hooks.hooks.deny = cargo {
    name = "deny";
    packages = [ pkgs.cargo-deny ];
    files = "Cargo\\.(toml|lock)$";
    text = "cargo deny --locked --config ${./deny.toml} check";
  };
}
