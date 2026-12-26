@test "builds and runs a program" {
  run go run .
  [ "$output" = hello ]
}
