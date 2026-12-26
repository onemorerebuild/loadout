# Breaks a copy of loadout, and looks if parts.bats notices that and says what is wrong.
setup() {
  cd "$DEVENV_ROOT"
  git ls-files -z --cached --others --exclude-standard | xargs -0 cp --parents --no-dereference -t "$BATS_TEST_TMPDIR"
  cd "$BATS_TEST_TMPDIR"
  git init --quiet
}

says() {
  local test=$1 line
  shift
  git add .
  run env -i HOME="$HOME" PATH="$PATH" DEVENV_ROOT="$PWD" parts "$test"
  [ "$status" != 0 ]
  for line; do
    [[ $output == *"$line"* ]] || {
      echo "Does not say: $line"
      return 1
    }
  done
}

@test "a part without a test" {
  rm -r tests/linters/data/taplo
  says "every part" "Without a test: linters/data/taplo" "Add tests/<part>/works/test.bats"
}

@test "a linter with nothing to refuse" {
  rm -r tests/linters/data/taplo/bad-layout
  says "every part" "Without a test: linters/data/taplo"
}

@test "a linter that accepts what is wrong" {
  cp tests/linters/data/taplo/{good,bad-layout}/file.toml
  says "linters/data/taplo refuses" "linters/data/taplo refuses bad-layout" "It has to refuse this, and does not."
}

@test "a linter that refuses what is good" {
  cp tests/linters/data/taplo/{bad-layout,good}/file.toml
  says "linters/data/taplo accepts" "linters/data/taplo accepts good" '+name = "one"'
}

@test "a linter that its language forgot" {
  sed -i /gofmt/d languages/go/devenv.yaml
  says "languages/go/linters/gofmt accepts" "gofmt is not on."
}

@test "an option that does not exist" {
  sed -i s/enable/nothing/ languages/go/devenv.nix
  says "languages/go works" "The option \`languages.go.nothing' does not exist" "In \`languages/go/devenv.nix'"
}

@test "a mistake in the Nix code" {
  echo '{ languages.go.enable = true }' >languages/go/devenv.nix
  says "languages/go works" "unexpected '}', expecting ';'" "at languages/go/devenv.nix:1:30"
}

@test "a test that fails" {
  sed -i s/hello/other/ tests/languages/go/works/main.go
  says "languages/go works" "not ok 1 builds and runs a program" "\`[ \"\$output\" = hello ]' failed" "other"
}

@test "a test that proves nothing" {
  printf '@test "is there" {\n  true\n}\n' >>tests/languages/go/works/test.bats
  says "languages/go is needed" "These pass without it too, so they prove nothing." "is there"
}
