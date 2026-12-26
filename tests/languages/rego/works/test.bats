@test "answers a question" {
  opa eval --data one.rego --input input.json --fail data.one.allow
}
