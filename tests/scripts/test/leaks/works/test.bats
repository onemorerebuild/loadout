@test "finds a secret that is only in the history" {
  git commit --quiet --message "feat: one"
  leaks
  printf 'token = "ghp_%s"\n' "$(head -c 999 /dev/urandom | tr -dc a-zA-Z0-9 | head -c 36)" >config
  git add config
  git commit --quiet --no-verify --message "feat: two"
  git rm --quiet config
  git commit --quiet --no-verify --message "feat: three"
  run leaks
  [[ "$output" == *"leaks found: 1"* ]]
}
