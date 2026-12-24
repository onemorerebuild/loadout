{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "opa-format";
    runtimeInputs = [ pkgs.open-policy-agent ];
    text = ''
      opa fmt --write "$@"
    '';
  };
in
{
  git-hooks.hooks.opa-format = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.rego$";
  };
}
