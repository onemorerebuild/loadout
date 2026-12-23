{ pkgs, ... }:
{
  packages = [ pkgs.niks3 ];

  # A build task leaves its results as links in $DEVENV_STATE/build.
  tasks."publish:niks3" = {
    status = ''[ "''${GITHUB_REF:-}" != refs/heads/dev ] || [ -z "''${NIKS3_SERVER_URL:-}" ]'';
    exec = ''
      set -o pipefail
      shopt -s nullglob
      nix path-info "$DEVENV_PROFILE" "$(readlink -f "$(command -v devenv)")" "$DEVENV_STATE"/build/* |
        xargs niks3 push --auth-token-script "$NIKS3_AUTH_TOKEN_SCRIPT"
    '';
    after = [ "devenv:enterTest" ];
    before = [ "publish:done" ];
  };
}
