{ lib, pkgs, ... }:
{
  git-hooks.hooks.azure-pipelines = {
    enable = true;
    stages = [ "pre-commit" ];
    package = pkgs.check-jsonschema;
    entry = lib.getExe pkgs.check-jsonschema;
    args = [
      "--builtin-schema=vendor.azure-pipelines"
      "--data-transform=azure-pipelines"
      # The schema has patterns that the default one refuses.
      "--regex-variant=nonunicode"
    ];
    files = "(^|/)azure-?pipelines[^/]*\\.ya?ml$|(^|/)\\.?(azure-?)?pipelines/.*\\.ya?ml$";
  };
}
