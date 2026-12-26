# Tests every part of loadout in a new repository.
#
#   tests/<part>/good*/         a linter has to accept each of these
#   tests/<part>/bad-*/         and to refuse each of these: the name says what is wrong
#   tests/<part>/works/*.bats   each test has to pass, and to fail without the part
load repository

lint() {
  in_repository "$1" "$DEVENV_ROOT/tests/$1/$2" bash "$DEVENV_ROOT/tests/linter.sh" "${1##*/}"
}

accepts() {
  lint "$@"
  [ "$status" = 0 ] || wrong "It has to accept this, and does not."
}

refuses() {
  lint "$@"
  [ "$status" != 0 ] || wrong "It has to refuse this, and does not."
}

works() {
  in_repository "$1" "$DEVENV_ROOT/tests/$1/works" bats --print-output-on-failure .
  [ "$status" = 0 ] || wrong "It does not work."
}

fails_without() {
  WITHOUT=1 in_repository "$1" "$DEVENV_ROOT/tests/$1/works" bats --formatter tap .
  output=$(sed -n 's/^ok [0-9]* //p' <<<"$output")
  [ -z "$output" ] || wrong "These pass without it too, so they prove nothing."
}

wrong() {
  echo "$1"
  return 1
}

# What another file takes with `import` is a helper, and no part.
parts() {
  local helpers
  helpers=$(git grep -hoE 'import [./]+[^ ;()]+\.nix' -- '*.nix' | sed 's#.*/##' | sort -u | paste -sd'|')
  git ls-files --cached --others --exclude-standard -- '*/*.nix' 'scripts/*.sh' ':!tests' |
    grep -vE "/(${helpers//./\\.})$" |
    sed -E 's#(/devenv)?\.nix$##; s#\.sh$##'
}

@test "every part has a test" {
  cd "$DEVENV_ROOT"
  missing=$(parts | while read -r part; do
    if ! compgen -G "tests/$part/works/*.bats" && ! { compgen -G "tests/$part/good*/" && compgen -G "tests/$part/bad*/"; }; then
      echo "MISSING $part"
    fi
  done | sed -n 's/^MISSING //p')
  if [ -n "$missing" ]; then
    echo "Without a test: ${missing//$'\n'/, }"
    echo "Add tests/<part>/works/test.bats, or for a linter tests/<part>/good/ and tests/<part>/bad-<what is wrong>/."
    false
  fi
}

# Every part has these, so then everything is tested.
shared=$'(^|\n)(\\.scripts|bases|git-hooks|devenv\\.lock|linters/[^/\n]*(\n|$)|scripts/devenv|tests/[^/\n]*(\n|$))'

# Without CHANGED everything is wanted. A linter of a language is tested together with that language.
wanted() {
  [[ -z ${CHANGED:-} || $CHANGED =~ $shared || $CHANGED =~ (^|$'\n')(tests/)?"${1%/linters/*}"[./] ]]
}

while read -r directory; do
  part=${directory%/*} example=${directory##*/}
  wanted "$part" || continue
  case $example in
    good*) bats_test_function --description "$part accepts $example" -- accepts "$part" "$example" ;;
    bad*) bats_test_function --description "$part refuses $example" -- refuses "$part" "$example" ;;
    works)
      bats_test_function --description "$part works" -- works "$part"
      bats_test_function --description "$part is needed for that" -- fails_without "$part"
      ;;
  esac
done < <(cd "$DEVENV_ROOT/tests" && find . -type d \( -name 'good*' -o -name 'bad*' -o -name works \) -prune -printf '%P\n' | sort)
