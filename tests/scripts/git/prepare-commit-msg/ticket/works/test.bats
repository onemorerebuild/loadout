@test "adds the number of the ticket to the message" {
  git switch --quiet --create 123-login
  git commit --quiet --message "feat: one"
  git log -1 --format=%B | grep -x "Refs: #123"
}
