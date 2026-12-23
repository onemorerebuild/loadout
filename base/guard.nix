{
  config,
  lib,
  pkgs,
  ...
}:
{
  tasks = {
    "guard:gitleaks" = {
      exec = ''
        PATH=${lib.makeBinPath [ pkgs.git ]}:$PATH
        ${lib.getExe pkgs.gitleaks} git --log-opts="--full-history HEAD" --redact --no-banner
      '';
      before = [ "guard:done" ];
    };

    "guard:lock" = {
      cwd = config.devenv.root;
      exec = ''
        ${lib.getExe pkgs.git} ls-files --error-unmatch devenv.lock >/dev/null || {
          echo "devenv.lock is not committed"
          exit 1
        }
      '';
      before = [ "guard:done" ];
    };
  };
}
