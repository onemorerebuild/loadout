@test "accepts a lock that is in git" {
  git add --force devenv.lock
  devenv tasks run guard:lock
}

@test "refuses a lock that is not in git" {
  git rm --quiet --cached --ignore-unmatch devenv.lock
  run devenv tasks run guard:lock
  [[ "$output" == *"devenv.lock is not committed"* ]]
}
