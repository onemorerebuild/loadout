{ lib, pkgs, ... }:
let
  check = pkgs.writeShellApplication {
    name = "file-length";
    text = ''
      limit=250
      failed=0
      for file; do
        lines=$(wc -l <"$file")
        if ((lines > limit)); then
          echo "$file: $lines lines, and $limit is the most. Give each task a file of its own."
          failed=1
        fi
      done
      exit "$failed"
    '';
  };
in
{
  git-hooks.hooks.file-length = {
    enable = true;
    stages = [ "pre-commit" ];
    package = check;
    entry = lib.getExe check;
    files = "\\.rs$";
  };
}
