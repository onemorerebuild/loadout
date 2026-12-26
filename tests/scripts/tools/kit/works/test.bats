@test "starts a script by its name" {
  git commit --quiet --message "feat: one"
  kit leaks
}
