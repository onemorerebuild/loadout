@test "fills in a chart" {
  run helm template one
  [[ "$output" == *"word: hello"* ]]
}
