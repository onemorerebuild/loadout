# Lets one linter look at all files, at the stage that it belongs to.
stage=$(sed '/^#/d' .pre-commit-config.yaml | jq -r --arg id "$1" '.repos[].hooks[] | select(.id == $id).stages[0]')
if [ -z "$stage" ]; then
  echo "$1 is not on. A linter of a language has to be in the imports of its devenv.yaml."
  exit 1
fi
prek run "$1" --all-files --hook-stage "$stage" --show-diff-on-failure | sed -E '/^- (hook id|exit code|duration)/d; /\.(Failed|Passed)$/d; /^$/d'
exit "${PIPESTATUS[0]}"
