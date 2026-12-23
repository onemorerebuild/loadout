{ config, pkgs, ... }:
{
  packages = [
    pkgs.jq
    pkgs.niks3
  ];

  # A build task leaves its results as links in $DEVENV_STATE/build.
  tasks."publish:niks3" = {
    status = ''[ "''${GITHUB_REF:-}" != refs/heads/dev ] || [ -z "''${NIKS3_SERVER_URL:-}" ]'';
    cwd = config.devenv.root;
    exec = ''
      set -euo pipefail
      shopt -s nullglob
      # Nix reads the source of an input before it knows what to fetch.
      sources=$(
        jq -r '.nodes[].locked | select(.type == "github") | "github:\(.owner)/\(.repo)/\(.rev)"' devenv.lock |
          while read -r source; do
            nix flake prefetch --json "$source" | jq -r .storePath
          done
      )
      nix path-info "$DEVENV_PROFILE" $sources "$DEVENV_STATE"/build/* |
        xargs niks3 push --auth-token-script "$NIKS3_AUTH_TOKEN_SCRIPT"

      # The name leads to the package without reading any source.
      devenv=$(nix path-info "$(readlink -f "$(command -v devenv)")")
      niks3 push --auth-token-script "$NIKS3_AUTH_TOKEN_SCRIPT" \
        --pin "devenv-$(jq -r .nodes.devenv.locked.rev devenv.lock)" "$devenv"
    '';
    after = [ "devenv:enterTest" ];
    before = [ "publish:done" ];
  };
}
