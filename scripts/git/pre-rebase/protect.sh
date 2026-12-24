# Refuses to rebase main and dev, which are shared.
branch=${PRE_COMMIT_PRE_REBASE_BRANCH:-$(git branch --show-current)}
case "$branch" in
  main | dev)
    echo "$branch is shared, so it is not rebased. Put your commits on a branch of their own:"
    echo "  git switch -c my-change"
    exit 1
    ;;
esac
