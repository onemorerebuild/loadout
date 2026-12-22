{ config, ... }:
{
  tasks."guard:stub" = {
    cwd = config.devenv.root;
    exec = ''
      status=0
      if ! git ls-files --error-unmatch devenv.lock >/dev/null 2>&1; then
        echo "devenv.lock is not committed"
        status=1
      fi
      if ! grep -rqsE '^ *uses: onemorerebuild/gauntlet/\.github/workflows/stages\.yml@' .github/workflows; then
        echo "no workflow calls onemorerebuild/gauntlet/.github/workflows/stages.yml"
        status=1
      fi
      exit "$status"
    '';
    before = [ "guard:done" ];
  };
}
