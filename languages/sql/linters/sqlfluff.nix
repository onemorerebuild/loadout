{ lib, ... }:
{
  git-hooks.hooks.sqlfluff = {
    enable = true;
    stages = [ "pre-commit" ];
    settings.dialect = lib.mkDefault "tsql";
  };
}
