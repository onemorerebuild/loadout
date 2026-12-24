{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "bicep-format";
    runtimeInputs = [ pkgs.bicep ];
    text = ''
      for file; do bicep format "$file"; done
    '';
  };
in
{
  git-hooks.hooks.bicep-format = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.bicep(param)?$";
  };
}
