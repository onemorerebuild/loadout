@test "builds a template" {
  bicep build main.bicep --outfile main.json
  run jq -r .outputs.word.value main.json
  [ "$output" = hello ]
}
