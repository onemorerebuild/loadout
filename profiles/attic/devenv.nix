{ pkgs, ... }:
let
  push = pkgs.writeShellScript "attic-push" ''
    set -euo pipefail
    XDG_CONFIG_HOME=$(mktemp -d)
    export XDG_CONFIG_HOME
    trap 'rm -rf "$XDG_CONFIG_HOME"' EXIT
    attic login ci "$ATTIC_URL" "$ATTIC_TOKEN"
    attic push --ignore-upstream-cache-filter ci:main "$DEVENV_PROFILE" "$(command -v devenv)"
  '';
in
{
  packages = [
    pkgs.attic-client
    pkgs.secretspec
  ];

  tasks."publish:attic" = {
    status = ''[ "''${GITHUB_REF:-}" != refs/heads/dev ] || [ -z "''${ATTIC_URL:-}" ]'';
    exec = "secretspec run -f ${./secretspec.toml} -- ${push}";
    after = [ "devenv:enterTest" ];
    before = [ "publish:done" ];
  };
}
