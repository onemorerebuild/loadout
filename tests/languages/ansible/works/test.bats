@test "runs a playbook" {
  run ansible-playbook playbook.yml
  [[ "$output" == *'"msg": "hello"'* ]]
}
