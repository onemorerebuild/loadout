{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.git-hooks;

  # git runs this hook in a new worktree, which has no list of hooks yet. It gets the one of the main worktree.
  worktree = pkgs.writeText "worktree" ''
    # loadout: worktree
    if [ ! -e ${cfg.configPath} ]; then
      main=$(git worktree list --porcelain | sed -n '1s/^worktree //p')
      cp -P "$main/${cfg.configPath}" ${cfg.configPath} 2>/dev/null || exit 0
    fi
  '';
in
{
  tasks = {
    # devenv test runs only the hooks of pre-commit.
    "git-hooks:pre-push" = {
      exec = ''${lib.getExe cfg.package} run --all-files --hook-stage pre-push --config "$DEVENV_ROOT/${cfg.configPath}"'';
      after = [ "devenv:git-hooks:install" ];
      before = [ "devenv:enterTest" ];
    };

    "git-hooks:worktree" = {
      cwd = config.devenv.root;
      exec = ''
        hook=$(${lib.getExe pkgs.git} rev-parse --path-format=absolute --git-path hooks/post-checkout 2>/dev/null) || exit 0
        if [ -f "$hook" ] && ! grep -q "loadout: worktree" "$hook"; then
          sed -i "1r ${worktree}" "$hook"
        fi
      '';
      after = [ "devenv:git-hooks:install" ];
      before = [ "devenv:enterShell" ];
    };
  };
}
