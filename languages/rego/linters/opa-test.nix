{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "opa-test";
    runtimeInputs = [
      pkgs.findutils
      pkgs.git
      pkgs.open-policy-agent
    ];
    text = ''
      git ls-files -z '*.rego' | xargs -0 -r opa test
    '';
  };
in
{
  git-hooks.hooks.opa-test = {
    enable = true;
    stages = [ "pre-push" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.rego$";
    pass_filenames = false;
  };
}
