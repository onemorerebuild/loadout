@test "refuses to rebase dev, and nothing else" {
  git commit --quiet --message "feat: one"
  git commit --quiet --message "feat: two" --allow-empty
  git rebase --force-rebase HEAD~1
  git switch --quiet --create dev
  run git rebase --force-rebase HEAD~1
  [[ "$output" == *"dev is shared"* ]]
}
