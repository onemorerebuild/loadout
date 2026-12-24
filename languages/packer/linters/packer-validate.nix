{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "packer-validate";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.git
      pkgs.packer
    ];
    text = ''
      git ls-files '*.pkr.hcl' | xargs -r -n1 dirname | sort -u | while read -r dir; do
        packer validate -syntax-only "$dir"
      done
    '';
  };
in
{
  git-hooks.hooks.packer-validate = {
    enable = true;
    stages = [ "pre-push" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.pkr(vars)?\\.hcl$";
    pass_filenames = false;
  };
}
