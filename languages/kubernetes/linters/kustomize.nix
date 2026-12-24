{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "kustomize";
    runtimeInputs = [
      pkgs.git
      pkgs.kustomize
    ];
    text = ''
      git ls-files '*kustomization.yaml' '*kustomization.yml' | while read -r file; do
        echo "$file"
        kustomize build "$(dirname "$file")" >/dev/null
      done
    '';
  };
in
{
  git-hooks.hooks.kustomize = {
    enable = true;
    stages = [ "pre-push" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.ya?ml$";
    pass_filenames = false;
  };
}
