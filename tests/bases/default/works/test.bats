@test "keeps the files of devenv out of git" {
  grep -x ".devenv\*" .gitignore
}
