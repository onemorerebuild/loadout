# shellcheck shell=bash
# Breaks every function of the packages that changed, one at a time. When all tests stay green then, none of them
# checks it.

packages() {
  cargo metadata --locked --no-deps --format-version 1 |
    jq -r '.packages[] | [.name, (.manifest_path | rtrimstr("/Cargo.toml"))] | @tsv'
}

has_changed() {
  if ! git rev-parse --quiet --verify origin/dev >/dev/null; then return 0; fi
  ! git diff --quiet --merge-base origin/dev -- "$1"
}

changed_packages() {
  local name directory
  packages | while IFS=$'\t' read -r name directory; do
    if has_changed "$directory"; then echo "$name"; fi
  done
}

names=$(changed_packages)
if [ -z "$names" ]; then
  echo "No package changed."
  exit
fi

# Each job builds in its own copy. In a directory that they share, one can test what another one broke.
export CARGO_TARGET_DIR=target
output=$(mktemp -d)
trap 'rm -rf "$output"' EXIT
mapfile -t selection <<<"$names"
cargo mutants "${selection[@]/#/--package=}" --no-config --all-features --cargo-arg=--locked --test-tool nextest \
  --jobs 4 --no-shuffle --no-times --output "$output"
