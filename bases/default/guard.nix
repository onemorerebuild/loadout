{
  config,
  lib,
  pkgs,
  ...
}:
{
  # With --from the lock stays out of the repository.
  tasks."guard:lock" = lib.mkIf (builtins.pathExists (/. + config.devenv.root + "/devenv.yaml")) {
    cwd = config.devenv.root;
    exec = ''
      ${lib.getExe pkgs.git} ls-files --error-unmatch devenv.lock >/dev/null || {
        echo "devenv.lock is not committed"
        exit 1
      }
    '';
    before = [ "guard:done" ];
  };
}
