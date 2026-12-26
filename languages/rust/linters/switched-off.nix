{
  # Git remembers old code, so it does not have to stay in a comment or behind a condition that is never true.
  git-hooks.hooks.switched-off = {
    enable = true;
    name = "no code that is switched off";
    stages = [ "pre-commit" ];
    language = "pygrep";
    entry = "^\\s*//([^/!].*)?[;{}]\\s*$|^\\s*/\\*[^*!]|#!?\\[cfg\\((any\\(\\)|false)\\)";
    files = "\\.rs$";
  };
}
