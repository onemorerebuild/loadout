@test "takes clan from the pins of the repository" {
  run clan
  [ "$output" = "the clan of this repository" ]
}
