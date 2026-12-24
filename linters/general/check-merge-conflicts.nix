{
  git-hooks.hooks.check-merge-conflicts = {
    enable = true;
    stages = [ "pre-commit" ];
    # Without this it only looks while git is merging.
    args = [ "--assume-in-merge" ];
  };
}
