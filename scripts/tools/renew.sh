# Takes the newest loadout, and shows what changes with it.
cd "$DEVENV_ROOT"
locked() { jq -r ".nodes.loadout.locked.$1 // empty" devenv.lock; }

old=$(locked rev)
if [ -z "$old" ]; then
  echo "This repository does not take loadout from GitHub."
  exit 1
fi

devenv update loadout
new=$(locked rev)
if [ "$old" = "$new" ]; then
  echo "Nothing new. A repository on a tag stays there until devenv.yaml says another one."
  exit 0
fi

history=$(mktemp -d)
trap 'rm -rf "$history"' EXIT
git clone --quiet --bare --filter=blob:none "https://github.com/$(locked owner)/$(locked repo)" "$history"
echo "New in loadout:"
git -C "$history" log --no-merges --format='  %s' "$old..$new"
echo "Try it with devenv test, and commit devenv.lock. To go back: git restore devenv.lock"
