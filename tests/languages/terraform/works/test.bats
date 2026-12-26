@test "applies a configuration" {
  tofu init
  tofu apply -auto-approve
  run tofu output -raw word
  [ "$output" = hello ]
}
