{
  git-hooks.hooks.nixfmt = {
    enable = true;
    stages = [ "pre-commit" ];
  };
}
