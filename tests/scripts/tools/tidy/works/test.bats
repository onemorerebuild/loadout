@test "removes a branch that is merged and gone, and no other" {
  git commit --quiet --message "feat: one"
  git switch --quiet --create dev
  git clone --quiet --bare . ../origin
  git remote add origin ../origin
  git fetch --quiet
  git switch --quiet --create merged
  git push --quiet --no-verify --set-upstream origin merged
  git switch --quiet dev
  git push --quiet --no-verify origin --delete merged
  git branch only-here

  echo y | tidy
  run git branch --format "%(refname:short)"
  [ "$output" = "$(printf 'dev\nonly-here\nwork')" ]
}
