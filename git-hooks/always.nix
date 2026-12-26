# A repository can add checks, and not take away one of loadout.
{
  config,
  lib,
  options,
  ...
}:
let
  isFromLoadout = definition: lib.hasPrefix "${toString ../.}/" (toString definition.file);

  turnedOn =
    definition:
    lib.attrNames (lib.filterAttrs (_: hook: hook.enable or false) (definition.value.hooks or { }));

  always = lib.concatMap turnedOn (
    lib.filter isFromLoadout options.git-hooks.definitionsWithLocations
  );

  turnedOff = lib.filter (name: !config.git-hooks.hooks.${name}.enable) always;
in
{
  assertions = [
    {
      assertion = turnedOff == [ ];
      message = "${lib.concatStringsSep ", " turnedOff}: this comes from loadout, and a repository cannot turn it off.";
    }
  ];
}
