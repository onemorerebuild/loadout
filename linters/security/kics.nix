{ lib, pkgs, ... }:
let
  # The package comes without its rules.
  rules = pkgs.runCommand "kics-rules" { } ''
    mkdir "$out"
    cp -r ${pkgs.kics.src}/assets/{queries,libraries} "$out"
    chmod -R u+w "$out"
    find "$out/queries" -type d -name test -prune -exec rm -r {} +
  '';

  check = pkgs.writeShellApplication {
    name = "kics";
    runtimeInputs = [
      pkgs.gnused
      pkgs.kics
    ];
    text = ''
      # Everything before "Scanning with" is a banner.
      kics scan --path . --queries-path ${rules}/queries --libraries-path ${rules}/libraries \
        --exclude-paths .devenv,.direnv,.git --disable-secrets --disable-full-descriptions \
        --minimal-ui --no-progress --no-color --fail-on high,critical |
        sed -n '/^Scanning with/,$p'
    '';
  };
in
{
  # Looks for settings that are not safe, in Terraform, Bicep, ARM, Kubernetes, Docker and more.
  git-hooks.hooks.kics = {
    enable = true;
    stages = [ "pre-push" ];
    package = check;
    entry = lib.getExe check;
    pass_filenames = false;
    always_run = true;
  };
}
