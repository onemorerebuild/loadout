@test "runs a program" {
  run lua main.lua
  [ "$output" = hello ]
}
