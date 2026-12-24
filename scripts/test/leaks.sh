# Looks for secrets in what is being pushed, or in the whole history when there is no push.
range=${PRE_COMMIT_FROM_REF:+$PRE_COMMIT_FROM_REF..}${PRE_COMMIT_TO_REF:-HEAD}
gitleaks git --log-opts="--full-history $range" --redact --no-banner
