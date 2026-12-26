# shellcheck shell=bash
# Runs a check in every directory with a Cargo.lock: everywhere CHECK
check=$1

workspaces() {
  local lock
  git ls-files -- ':(glob)**/Cargo.lock' | while read -r lock; do dirname "$lock"; done
}

check_all() {
  local directory failed=0
  while read -r directory; do
    (cd "$directory" && "$check" </dev/null) || failed=1
  done
  return "$failed"
}

directories=$(workspaces)
if [ -z "$directories" ]; then
  echo "There is no Cargo.lock in git, so it is not clear what to check."
  exit 1
fi
check_all <<<"$directories"
