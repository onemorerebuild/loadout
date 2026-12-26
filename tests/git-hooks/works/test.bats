@test "gives a new worktree the hooks at once" {
  git commit --quiet --message "feat: one"
  git worktree add --quiet ../other
  [ -e ../other/.pre-commit-config.yaml ]
}
