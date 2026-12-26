@test "refuses a file of more than 500 KB" {
  head -c 600000 /dev/zero >large
  git add large
  run prek run check-added-large-files --all-files
  [[ "$output" == *"large (586 KB) exceeds 500 KB"* ]]
}
