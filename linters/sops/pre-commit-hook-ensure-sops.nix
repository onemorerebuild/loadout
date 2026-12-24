{
  git-hooks.hooks.pre-commit-hook-ensure-sops = {
    enable = true;
    stages = [ "pre-commit" ];
  };
}
