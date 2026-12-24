{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "packer-format";
    runtimeInputs = [ pkgs.packer ];
    text = ''
      for file; do packer fmt "$file"; done
    '';
  };
in
{
  git-hooks.hooks.packer-format = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.pkr(vars)?\\.hcl$";
  };
}
