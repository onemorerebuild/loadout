# Opens a menu of every script. With a name it starts that one: kit refresh
if [ $# -gt 0 ]; then
  exec "$@"
fi

cd "$KIT_SCRIPTS"
choice=$(
  # The scripts for the message of a commit only work on that message.
  find -L . -name '*.sh' ! -name kit.sh ! -path '*commit-msg/*' -printf '%P\n' | sort |
    while read -r file; do
      about=$(head -n 1 "$file")
      printf '%s\t%-6s  %-12s  %s\n' "$file" "${file%%/*}" "$(basename "$file" .sh)" "${about#\# }"
    done |
    fzf --delimiter='\t' --with-nth=2 --layout=reverse --border --border-label=' kit ' \
      --info=hidden --prompt='> ' --footer='enter: start   esc: close' \
      --preview='cat {1}' --preview-window='down,60%,wrap'
) || exit 0

cd "$OLDPWD"
exec "$(basename "${choice%%$'\t'*}" .sh)"
