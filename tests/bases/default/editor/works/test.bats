setup() {
  echo '{ languages.go.enable = true; }' >devenv.local.nix
}

@test "leaves what is only for an editor out of devenv test" {
  run devenv eval --option devenv.isTesting:bool true packages
  [[ $output == *-go-1* ]]
  [[ $output != *-gopls-* ]]
  [[ $output != *-delve-* ]]
}

@test "keeps it in a normal shell" {
  run devenv eval packages
  [[ $output == *-gopls-* ]]
  [[ $output == *-delve-* ]]
}
