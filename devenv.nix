{ pkgs, ... }:
{
  # For the tests of loadout itself: bats needs it to run them at the same time.
  packages = [ pkgs.parallel ];

  git-hooks = {
    # Half of the examples there is wrong on purpose.
    excludes = [ "^tests/" ];
    hooks.statix.settings.ignore = [ "tests" ];

    # Checked when they are built, like .scripts of any other repository.
    hooks.shellcheck.excludes = [ "^scripts/" ];
  };
}
