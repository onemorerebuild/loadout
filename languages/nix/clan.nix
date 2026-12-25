{ config, pkgs, ... }:
let
  pins = import (/. + config.devenv.root + "/.tack");
in
{
  # From the pins of the repository, so the command always matches its clan.
  packages = [ pins.clan-core.packages.${pkgs.stdenv.hostPlatform.system}.clan-cli ];
}
