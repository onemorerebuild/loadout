@test "refuses a commit on dev" {
  git commit --quiet --message "feat: on a branch of its own"
  git switch --quiet --create dev
  run git commit --allow-empty --message "feat: on dev itself"
  [ "$status" != 0 ]
}
