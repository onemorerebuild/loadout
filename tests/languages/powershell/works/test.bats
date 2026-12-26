@test "runs a script" {
  run pwsh -NoProfile -File one.ps1
  [ "$output" = hello ]
}
