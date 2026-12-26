@test "a repository cannot turn a check off" {
  echo '{ lib, ... }: { git-hooks.hooks.gitleaks.enable = lib.mkForce false; }' >devenv.local.nix
  run devenv shell -- true
  [[ $output == *"gitleaks: this comes from loadout, and a repository cannot turn it off."* ]]
}
