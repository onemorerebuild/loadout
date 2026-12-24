{ lib, pkgs, ... }:
let
  toolkit = pkgs.fetchFromGitHub {
    owner = "Azure";
    repo = "arm-ttk";
    rev = "2aa61e7b9d4eb764c4e3bce7f07973adf633eeff";
    hash = "sha256-iemIKSMkiz247yRAFXb8yEfPxiLxKmcQ+tz0FozyF9U=";
  };

  script = pkgs.writeText "arm.ps1" ''
    Import-Module ${toolkit}/arm-ttk/arm-ttk.psd1
    $failed = 0
    foreach ($file in $args) {
      Test-AzTemplate -TemplatePath $file | Where-Object { -not $_.Passed } | ForEach-Object {
        $failed = 1
        "''${file}: $($_.Name): $($_.Errors.Exception.Message -join '; ')"
      }
    }
    exit $failed
  '';

  check = pkgs.writeShellApplication {
    name = "arm";
    runtimeInputs = [
      pkgs.gnugrep
      pkgs.powershell
    ];
    text = ''
      mapfile -t templates < <(grep -lE 'schema\.management\.azure\.com/.*deploymentTemplate\.json' "$@" || true)
      [ ''${#templates[@]} -gt 0 ] || exit 0
      export POWERSHELL_TELEMETRY_OPTOUT=1 POWERSHELL_UPDATECHECK=Off
      pwsh -NoProfile -NonInteractive -File ${script} "''${templates[@]}"
    '';
  };
in
{
  # Only the JSON files that say they are a template.
  git-hooks.hooks.arm = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.json$";
    require_serial = true;
  };
}
