# Makes a new repository that takes one part of loadout, with the files of an example in it, and runs a command in its
# devenv. With WITHOUT=1 the part is empty.
in_repository() {
  local part=$1 files=$2 import=${1%/linters/*}
  shift 2
  cd "$BATS_TEST_TMPDIR"
  mkdir -p loadout repo home bin
  (cd "$DEVENV_ROOT" && git ls-files -z --cached --others --exclude-standard -- ':!tests' |
    xargs -0 cp --parents -t "$BATS_TEST_TMPDIR/loadout")
  if [ -n "${WITHOUT:-}" ]; then empty "loadout/$part"; fi

  # A linter of a language comes with that language.
  [ -e "loadout/$import/devenv.nix" ] || import+=.nix
  {
    sed '/^imports:/,$d' loadout/bases/default/devenv.yaml
    printf '  loadout:\n    url: path:%s\n    flake: false\n' "$PWD/loadout"
    printf 'imports:\n  - loadout/bases/default\n'
    if [ -z "${WITHOUT:-}" ] && [ -e "loadout/$import" ]; then echo "  - loadout/$import"; fi
  } >repo/devenv.yaml
  cat >repo/devenv.nix <<EOF
{
  # Of the machine itself only what is in bin: a runner of GitHub already has many languages.
  enterShell = "export HOME=$PWD/home PATH=\$PATH:$PWD/bin; touch $PWD/started";
}
EOF
  ln -sf "$(command -v devenv)" "$(command -v nix)" "$(command -v nix-build)" "$(command -v bats)" bin
  cp -r "$files/." repo
  cd repo
  git init --quiet --initial-branch work
  git config user.name test
  git config user.email test@example.org
  git add .
  # Without the BATS_ of this test, because the command can be bats too.
  run env -i HOME="$HOME" PATH="$PATH" devenv --quiet shell --clean -- "$@"
  output=$(sed -E '
    s/\x1b\[[0-9;]*m//g
    /^([•✓] Running |warning: ignoring the client|waiting for another Nix process|1\.\.[0-9]+$|.* bats_readlinkf: command)/d
  ' <<<"$output")
  if [ ! -e ../started ] && [ -z "${WITHOUT:-}" ]; then
    output="The devenv does not load: $(reason)"
    return 1
  fi
}

# Leaves nothing in a part, so that a test can show that it needs it.
empty() {
  local file
  rm -f "$1.sh"
  for file in "$1/devenv.nix" "$1.nix"; do
    if [ -e "$file" ]; then echo '{ }' >"$file"; fi
  done
}

# Nix shows pages of its own code first, and at the end the place in ours and the reason.
reason() {
  {
    awk '/error:/ { text = "" } { text = text $0 "\n" } END { printf "%s", text }' <<<"$output"
    grep -oE "at $BATS_TEST_TMPDIR/loadout/[^ ]+" <<<"$output" | tail -n 1
  } | sed -E "s#$BATS_TEST_TMPDIR/loadout/##g; s/^ *error: *//; s/:$//; /^ *$/d"
}
