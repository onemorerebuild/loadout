{ lib, ... }:
{
  # Only links within the repository: a website that is down must not stop a push.
  git-hooks.hooks.lychee = {
    enable = true;
    stages = [ "pre-push" ];
    files = "\\.md$";
    settings.flags = lib.mkDefault "--offline";
  };
}
