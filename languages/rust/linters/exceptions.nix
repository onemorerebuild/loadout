{
  # An exception to a rule is for one place, with a reason.
  git-hooks.hooks.exceptions = {
    enable = true;
    name = "no exception for a whole file";
    stages = [ "pre-commit" ];
    language = "pygrep";
    entry = "#!\\[(.*\\W)?(allow|expect)\\(";
    files = "\\.rs$";
  };
}
