{
  git-hooks.hooks.terraform-validate = {
    enable = true;
    stages = [ "pre-push" ];
  };
}
