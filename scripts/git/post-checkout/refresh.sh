# Fast-forwards every branch that follows one on GitHub and has no commits of its own.

# 1 is a switch of branch, 0 a checkout of files. During a rebase or bisect there is no branch.
[ "${PRE_COMMIT_CHECKOUT_TYPE:-1}" = 1 ] || exit 0
current=$(git branch --show-current)
[ -n "$current" ] || exit 0
git remote get-url origin >/dev/null 2>&1 || exit 0

fetched="$(git rev-parse --path-format=absolute --git-common-dir)/refresh-fetched"
# By hand it always fetches, at a switch once in ten minutes.
if [ -z "${PRE_COMMIT_CHECKOUT_TYPE:-}" ] || [ -z "$(find "$fetched" -mmin -10 2>/dev/null)" ]; then
  touch "$fetched"
  GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="ssh -o BatchMode=yes" \
    timeout 10 git fetch --quiet origin 2>/dev/null || echo "could not fetch, going on without"
fi

git for-each-ref --format='%(refname:short) %(objectname) %(upstream) %(worktreepath)' refs/heads |
  while read -r branch old upstream worktree; do
    [[ $upstream == refs/remotes/* ]] || continue
    new=$(git rev-parse --verify --quiet "$upstream") || continue
    [ "$old" != "$new" ] || continue
    git merge-base --is-ancestor "$old" "$new" || continue
    if [ "$branch" = "$current" ]; then
      git merge --ff-only --quiet "$new" >/dev/null 2>&1 || continue
    elif [ -z "$worktree" ]; then
      git update-ref "refs/heads/$branch" "$new" "$old" || continue
    else
      continue
    fi
    echo "$branch is up to date with ${upstream#refs/remotes/} again"
  done
