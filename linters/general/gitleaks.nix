{
  git-hooks.hooks.gitleaks = {
    enable = true;
    stages = [ "pre-commit" ];
    # Also when git-hooks.excludes leaves nothing else to check.
    always_run = true;
  };
}
