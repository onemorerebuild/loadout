# Removes branches that are merged and gone on GitHub, with their worktrees. Asks first.
git fetch --quiet --prune origin
current=$(git branch --show-current)

merged() {
  local ref
  for ref in origin/dev origin/main; do
    if git merge-base --is-ancestor "$1" "$ref" 2>/dev/null; then return 0; fi
  done
  return 1
}

branches=()
while IFS='|' read -r branch gone; do
  # A new branch counts as merged too, but it was never on GitHub and so is not gone there.
  [ "$gone" = "[gone]" ] || continue
  case "$branch" in main | dev | "$current") continue ;; esac
  if merged "$branch"; then branches+=("$branch"); fi
done < <(git for-each-ref --format='%(refname:short)|%(upstream:track)' refs/heads)

if [ ${#branches[@]} = 0 ]; then
  echo "Nothing to tidy."
  exit 0
fi

echo "Merged, and gone on GitHub:"
printf '  %s\n' "${branches[@]}"
read -r -p "Remove them here too? [y/N] " answer
[ "$answer" = y ] || exit 0

for branch in "${branches[@]}"; do
  worktree=$(git for-each-ref --format='%(worktreepath)' "refs/heads/$branch")
  # Git refuses when there is work in it that is not committed.
  if [ -n "$worktree" ] && ! git worktree remove "$worktree"; then
    echo "$branch stays"
    continue
  fi
  git branch --quiet -D "$branch"
  echo "$branch removed"
done
