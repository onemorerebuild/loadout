{ lib, ... }:
{
  # Not at pre-commit: devenv test runs those too, and on GitHub that is on dev.
  git-hooks.hooks.no-commit-to-branch = {
    enable = true;
    stages = [ "prepare-commit-msg" ];
    settings.branch = lib.mkDefault [
      "main"
      "dev"
    ];
  };
}
