{
  # GitHub runs as this user, so the profile turns itself on there.
  profiles.user.runner.extends = [ "runner" ];

  profiles.runner.module =
    { config, pkgs, ... }:
    {
      packages = [
        pkgs.jq
        pkgs.niks3
      ];

      # A build task links its results in $DEVENV_STATE/build: they may come from another cache, and then they
      # were not built here.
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
          built=$(
            nix path-info --all --json --json-format 1 |
              jq -r 'to_entries[] | select(.value.ultimate and .value.deriver) | .key'
          )
          nix path-info "$DEVENV_PROFILE" $sources $built "$DEVENV_STATE"/build/* |
            sort -u | xargs niks3 push --auth-token-script "$NIKS3_AUTH_TOKEN_SCRIPT"

          # The name leads to the package without reading any source.
          devenv=$(nix path-info "$(readlink -f "$(command -v devenv)")")
          niks3 push --auth-token-script "$NIKS3_AUTH_TOKEN_SCRIPT" \
            --pin "devenv-$(jq -r .nodes.devenv.locked.rev devenv.lock)" "$devenv"
        '';
        after = [ "devenv:enterTest" ];
        before = [ "publish:done" ];
      };
    };
}
