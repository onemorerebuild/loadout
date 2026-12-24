# Adds the ticket to the message: 123-login and feat/123-login are about ticket 123.
[ "${PRE_COMMIT_COMMIT_MSG_SOURCE:-}" != merge ] || exit 0
[[ "$(git branch --show-current)" =~ (^|/)([0-9]+)- ]] || exit 0
ticket="Refs: #${BASH_REMATCH[2]}"

if grep -qvE '^(#|[[:space:]]*$)' "$1"; then
  git interpret-trailers --in-place --if-exists addIfDifferent --trailer "$ticket" "$1"
else
  # Still empty: leave the first line for the subject, and a blank one below it.
  template=$(cat "$1")
  printf '\n\n%s\n%s\n' "$ticket" "$template" >"$1"
fi
