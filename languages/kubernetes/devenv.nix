{ pkgs, ... }:
{
  packages = [
    pkgs.kubectl
    pkgs.kustomize
    pkgs.yaml-language-server
  ];
}
