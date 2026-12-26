@test "says when there is nothing to renew" {
  run renew
  [ "$output" = "This repository does not take loadout from GitHub." ]
}
