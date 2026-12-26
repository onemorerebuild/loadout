@test "uploads at the end on a runner of GitHub" {
  run devenv --profile runner eval tasks.publish:niks3.before
  [[ "$output" == *"publish:done"* ]]
}
