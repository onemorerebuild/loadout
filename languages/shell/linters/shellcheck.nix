{
  # The scripts of devenv are checked when they are built.
  git-hooks.hooks.shellcheck = {
    enable = true;
    stages = [ "pre-commit" ];
    excludes = [ "^\\.scripts/" ];
  };
}
