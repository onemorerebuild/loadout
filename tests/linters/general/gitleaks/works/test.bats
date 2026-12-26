@test "refuses a secret" {
  # Made here: in a file of its own this repository would have a secret too.
  printf 'token = "ghp_%s"\n' "$(head -c 999 /dev/urandom | tr -dc a-zA-Z0-9 | head -c 36)" >config
  git add config
  run prek run gitleaks --all-files
  [[ "$output" == *"leaks found: 1"* ]]
}
