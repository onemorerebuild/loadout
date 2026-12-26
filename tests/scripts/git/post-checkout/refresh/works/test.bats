@test "takes what somebody else pushed" {
  git commit --quiet --message "feat: one"
  git clone --quiet --bare . ../origin
  git remote add origin ../origin
  git fetch --quiet
  git branch --quiet --set-upstream-to origin/work

  git clone --quiet ../origin ../other
  git -C ../other -c user.name=other -c user.email=other@example.org commit --quiet --allow-empty --message "feat: two"
  git -C ../other push --quiet

  refresh
  run git log -1 --format=%s
  [ "$output" = "feat: two" ]
}
