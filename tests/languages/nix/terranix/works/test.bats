@test "makes a configuration that tofu understands" {
  terranix config.nix >config.tf.json
  tofu init
  tofu apply -auto-approve
  run tofu output -raw word
  [ "$output" = hello ]
}
