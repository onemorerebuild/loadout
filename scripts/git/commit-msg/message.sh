# Checks the form of the message. The ruleset "commits" of the organisation has the same pattern.
types='feat|fix|chore|ci|docs|refactor|perf|test|build|style|revert|release'

subject=$(grep -m1 -vE '^(#|[[:space:]]*$)' "$1" || true)
if printf '%s\n' "$subject" | grep -qE "^(Merge |($types)(\([a-z0-9-]+\))?!?: )"; then
  exit 0
fi

cat <<EOF
This message has the wrong form:  $subject

  type: what changes              fix: let every run finish
  type(part): what changes        feat(pi): add the daemon
  type!: what changes             feat!: one base for every repository

A ! means that whoever uses this has to change something.
Types: ${types//|/, }
EOF
exit 1
