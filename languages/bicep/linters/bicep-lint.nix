{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "bicep-lint";
    runtimeInputs = [
      pkgs.bicep
      pkgs.gnugrep
    ];
    text = ''
      # A warning alone does not make bicep fail.
      failed=0
      for file; do
        report=$(bicep lint "$file" 2>&1) || failed=1
        if printf '%s\n' "$report" | grep -E ' : (Warning|Error) '; then failed=1; fi
      done
      exit "$failed"
    '';
  };
in
{
  git-hooks.hooks.bicep-lint = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.bicep(param)?$";
  };
}
