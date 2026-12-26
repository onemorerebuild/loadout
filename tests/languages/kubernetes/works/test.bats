@test "kubectl reads a manifest" {
  run kubectl kustomize .
  [[ "$output" == *"word: hello"* ]]
}

@test "kustomize reads a manifest" {
  run kustomize build .
  [[ "$output" == *"word: hello"* ]]
}
