@test "refuses a message without a type" {
  git commit --allow-empty --message "fix: let every run finish"
  run git commit --allow-empty --message "some change"
  [[ "$output" == *"This message has the wrong form"* ]]
}
