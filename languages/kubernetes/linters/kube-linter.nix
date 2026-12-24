{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "kube-linter";
    runtimeInputs = [
      pkgs.findutils
      pkgs.gnugrep
      pkgs.kube-linter
    ];
    text = ''
      mapfile -t manifests < <(grep -lE '^apiVersion:' "$@" | xargs -r grep -lE '^kind:' || true)
      [ ''${#manifests[@]} -gt 0 ] || exit 0
      kube-linter lint "''${manifests[@]}"
    '';
  };
in
{
  git-hooks.hooks.kube-linter = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.ya?ml$";
  };
}
