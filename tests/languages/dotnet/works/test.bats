@test "builds and runs a program" {
  # Without this a server stays behind, and bats waits for it.
  run dotnet run --disable-build-servers
  [ "$output" = hello ]
}
