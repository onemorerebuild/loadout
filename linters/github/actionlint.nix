{
  git-hooks.hooks.actionlint = {
    enable = true;
    stages = [ "pre-commit" ];
    # Version 1.7.12 does not know this one yet.
    args = [
      "-ignore"
      "label \"ubuntu-26.04\" is unknown"
    ];
  };
}
