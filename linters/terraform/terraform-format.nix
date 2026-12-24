{
  git-hooks.hooks.terraform-format = {
    enable = true;
    stages = [ "pre-commit" ];
  };
}
