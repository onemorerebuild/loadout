# What is only for an editor stays out of devenv test: nobody writes code there, and it can be almost half of a shell.
{
  config,
  lib,
  options,
  ...
}:
let
  # Without a switch of their own.
  tools = [
    "bicep-lsp"
    "delve"
    "go-tools"
    "gomodifytags"
    "gotests"
    "gotools"
    "iferr"
    "impl"
    "nib"
    "powershell-editor-services"
    "vulnix"
    "yaml-language-server"
  ];
in
{
  options.packages = lib.mkOption {
    type = lib.types.listOf lib.types.package;
    apply = lib.filter (package: !config.devenv.isTesting || !lib.elem (lib.getName package) tools);
  };

  config.languages = lib.mkIf config.devenv.isTesting (
    lib.mapAttrs (_: _: { lsp.enable = lib.mkForce false; }) (
      lib.filterAttrs (_: language: language ? lsp) options.languages
    )
  );
}
