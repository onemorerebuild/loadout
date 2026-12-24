{ config, lib, ... }:
let
  cfg = config.git-hooks;
in
{
  # devenv test runs only the hooks of pre-commit.
  tasks."git-hooks:pre-push" = {
    exec = ''${lib.getExe cfg.package} run --all-files --hook-stage pre-push --config "$DEVENV_ROOT/${cfg.configPath}"'';
    after = [ "devenv:git-hooks:install" ];
    before = [ "devenv:enterTest" ];
  };
}
