{ lib, pkgs, ... }:
let
  script = pkgs.writeText "lint.ps1" ''
    $ErrorActionPreference = 'Stop'
    Import-Module ${import ./module.nix pkgs}/PSScriptAnalyzer.psd1
    # A repository chooses its own rules in this file.
    $options = @{}
    if (Test-Path PSScriptAnalyzerSettings.psd1) { $options.Settings = 'PSScriptAnalyzerSettings.psd1' }
    $found = @($args | ForEach-Object { Invoke-ScriptAnalyzer -Path $_ @options })
    $found | ForEach-Object { "$($_.ScriptPath):$($_.Line): $($_.RuleName): $($_.Message)" }
    exit [int]($found.Count -gt 0)
  '';

  check = pkgs.writeShellApplication {
    name = "psscriptanalyzer";
    runtimeInputs = [ pkgs.powershell ];
    text = ''
      export POWERSHELL_TELEMETRY_OPTOUT=1 POWERSHELL_UPDATECHECK=Off
      pwsh -NoProfile -NonInteractive -File ${script} "$@"
    '';
  };
in
{
  git-hooks.hooks.psscriptanalyzer = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.(ps1|psm1|psd1)$";
    require_serial = true;
  };
}
