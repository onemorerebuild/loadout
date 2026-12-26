@test "builds and runs a program" {
  run cargo run --quiet --offline
  [ "$output" = hello ]
}
