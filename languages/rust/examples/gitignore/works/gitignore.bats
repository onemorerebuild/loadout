@test "keeps what cargo builds out of git" {
  grep -x target .gitignore
}
