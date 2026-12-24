{
  git-hooks.hooks.ansible-lint = {
    enable = true;
    stages = [ "pre-push" ];
  };
}
