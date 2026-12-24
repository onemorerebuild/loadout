{ lib, pkgs, ... }:
let
  schemas = pkgs.fetchgit {
    url = "https://github.com/yannh/kubernetes-json-schema";
    rev = "d1c4696e4196b30341bd6831f1eaead0585ce936";
    sparseCheckout = [ "v1.38.0-standalone-strict" ];
    hash = "sha256-Mi5vneO3HqI4xQDmMMCCsjWtVs7hUr9eAYyZ8Nd1e80=";
  };

  check = pkgs.writeShellApplication {
    name = "kubeconform";
    runtimeInputs = [
      pkgs.findutils
      pkgs.gnugrep
      pkgs.kubeconform
    ];
    text = ''
      mapfile -t manifests < <(grep -lE '^apiVersion:' "$@" | xargs -r grep -lE '^kind:' || true)
      [ ''${#manifests[@]} -gt 0 ] || exit 0
      kubeconform -strict -ignore-missing-schemas -skip Kustomization \
        -schema-location '${schemas}/v1.38.0-standalone-strict/{{ .ResourceKind }}{{ .KindSuffix }}.json' \
        "''${manifests[@]}"
    '';
  };
in
{
  # Only the YAML files that are a manifest. Kinds of your own have no schema here and are left alone.
  git-hooks.hooks.kubeconform = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.ya?ml$";
  };
}
