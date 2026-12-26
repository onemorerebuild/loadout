# Tests the parts of loadout that changed. By hand also: parts all, or parts languages/go
cd "$DEVENV_ROOT"
only=
case "${1:-}" in
  "")
    CHANGED=$(git diff --name-only --merge-base origin/dev && git ls-files --others --exclude-standard)
    export CHANGED="${CHANGED:-nothing}"
    ;;
  all) ;;
  *) only="^$1" ;;
esac

# Only what is wrong, in our own words: GitHub shows the end, and there it would be between everything that is good.
bats --jobs 4 --print-output-on-failure --filter "$only" tests |
  grep -vE '^ok |^# +\(?from function|\|\| wrong '
