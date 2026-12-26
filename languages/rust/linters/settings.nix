{
  # The rules are the same in every repository, so none of them has settings of its own.
  git-hooks.hooks.settings = {
    enable = true;
    name = "no own settings for rust";
    stages = [ "pre-commit" ];
    language = "fail";
    entry = "Remove this. The rules for Rust are the same in every repository, and they are in loadout.";
    files = "(^|/)(\\.?(clippy|deny|rustfmt)|\\.cargo/(deny|mutants)|\\.config/(deny|nextest))\\.toml$";
  };
}
