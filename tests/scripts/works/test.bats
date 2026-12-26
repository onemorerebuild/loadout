@test "makes a command of every script of a repository" {
  run hello
  [ "$output" = "hello from this repository" ]
}
