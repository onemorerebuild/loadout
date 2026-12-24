{
  config,
  lib,
  pkgs,
  ...
}:
let
  check = pkgs.writeShellApplication {
    name = "dotnet-format";
    runtimeInputs = [ config.languages.dotnet.package ];
    text = ''
      dotnet format whitespace . --folder --include "$@"
    '';
  };
in
{
  # Only the layout: style and analyzers need a project that builds.
  git-hooks.hooks.dotnet-format = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.cs$";
    require_serial = true;
  };
}
