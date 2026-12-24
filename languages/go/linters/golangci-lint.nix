{
  git-hooks.hooks.golangci-lint = {
    enable = true;
    stages = [ "pre-push" ];
  };
}
