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
  # Runs all tests at the same time, each in a process of its own. Also the ones that somebody ignores.
  git-hooks.hooks.nextest = cargo {
    name = "nextest";
    packages = [ pkgs.cargo-nextest ];
    files = "(\\.rs|Cargo\\.(toml|lock))$";
    text = ''
      # Otherwise insta writes down what it got, next to the test.
      export INSTA_UPDATE=no
      cargo nextest run --locked --workspace --all-features --run-ignored all --no-fail-fast
    '';
  };
}
