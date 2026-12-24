{
  # Otherwise it takes every YAML file for rules.
  git-hooks.hooks.promtool-rules = {
    enable = true;
    stages = [ "pre-commit" ];
    files = "(^|/)rules/.*\\.ya?ml$";
  };
}
