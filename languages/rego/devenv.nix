{ pkgs, ... }:
{
  packages = [
    pkgs.open-policy-agent
    pkgs.regal
  ];
}
