clippy() {
  cp "$1" src/main.rs
  git add .
  run prek run clippy --all-files --hook-stage pre-push
}

# The name of an example is that of its rule, and after a dash what it is about.
rule() {
  basename "$1" .rs | cut -d- -f1
}

@test "refuses each bad example, and says why" {
  wrong=0
  for example in refused/*.rs; do
    clippy "$example"
    if ! tr - _ <<<"$output" | grep -qE "_D (clippy::)?$(rule "$example")\`"; then
      echo "$example is not refused for this"
      wrong=1
    fi
  done
  [ "$wrong" = 0 ]
}

@test "accepts each good example" {
  for example in accepted/*.rs; do
    clippy "$example"
    [ "$status" = 0 ] || {
      echo "$example is refused: $output"
      false
    }
  done
}
