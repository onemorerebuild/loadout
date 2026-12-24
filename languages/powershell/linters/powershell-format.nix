{ lib, pkgs, ... }:
let
  script = pkgs.writeText "format.ps1" ''
    $ErrorActionPreference = 'Stop'
    Import-Module ${import ./module.nix pkgs}/PSScriptAnalyzer.psd1
    foreach ($file in $args) {
      $path = (Resolve-Path -LiteralPath $file).Path
      $bytes = [IO.File]::ReadAllBytes($path)
      $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF
      $old = [IO.File]::ReadAllText($path)
      if (-not $old) { continue }
      $new = Invoke-Formatter -ScriptDefinition $old
      if ($new -cne $old) { [IO.File]::WriteAllText($path, $new, [Text.UTF8Encoding]::new($bom)) }
    }
  '';

  check = pkgs.writeShellApplication {
    name = "powershell-format";
    runtimeInputs = [ pkgs.powershell ];
    text = ''
      export POWERSHELL_TELEMETRY_OPTOUT=1 POWERSHELL_UPDATECHECK=Off
      pwsh -NoProfile -NonInteractive -File ${script} "$@"
    '';
  };
in
{
  git-hooks.hooks.powershell-format = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.(ps1|psm1|psd1)$";
    require_serial = true;
  };
}
