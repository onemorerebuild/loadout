@test "runs a program" {
  run node main.js
  [ "$output" = hello ]
}

@test "checks types" {
  tsc --noEmit --strict main.ts
}
