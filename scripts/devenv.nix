# The directory of a script says what it is, and with that when it runs. The profile of a repository adds its own.
# Every script can be typed as a command too.
#
#   check/        quick checks         at a commit, and in devenv test
#   test/         short tests          at a push, and in devenv test
#   start/        starts something     only by hand
#   tools/        anything else        only by hand
#   github/       only on GitHub       in devenv test
#   git/<stage>/  belongs to git       at that stage
{
  config,
  lib,
  pkgs,
  ...
}:
let
  roots = [ ./. ] ++ lib.optional (config.loadout.scripts != null) config.loadout.scripts;

  entries = dir: lib.optionalAttrs (builtins.pathExists dir) (builtins.readDir dir);

  scripts =
    dir:
    lib.mergeAttrsList (
      map (
        root:
        lib.mapAttrs' (
          file: _:
          let
            name = lib.removeSuffix ".sh" file;
          in
          lib.nameValuePair name (
            pkgs.writeShellApplication {
              inherit name;
              text = builtins.readFile (root + "/${dir}/${file}");
            }
          )
        ) (lib.filterAttrs (file: _: lib.hasSuffix ".sh" file) (entries (root + "/${dir}")))
      ) roots
    );

  hooks =
    stage: dir:
    lib.mapAttrs (_: package: {
      enable = true;
      stages = [ stage ];
      inherit package;
      entry = lib.getExe package;
      always_run = true;
      # These two get the file with the message.
      pass_filenames = lib.elem stage [
        "commit-msg"
        "prepare-commit-msg"
      ];
      # What comes after the fact cannot fail, so it has to say what it did.
      verbose = lib.hasPrefix "post-" stage;
    }) (scripts dir);

  gitStages = lib.unique (lib.concatMap (root: lib.attrNames (entries (root + "/git"))) roots);
in
{
  options.loadout.scripts = lib.mkOption {
    type = lib.types.nullOr lib.types.path;
    default = null;
    description = "The scripts of a profile.";
  };

  config = {
    packages = [
      pkgs.fzf
      pkgs.jq
    ]
    ++ lib.concatMap (dir: lib.attrValues (scripts dir)) [
      "start"
      "tools"
      "github"
    ];

    # What kit shows: the scripts of both places together.
    env.KIT_SCRIPTS = pkgs.runCommand "kit-scripts" { } (
      lib.concatMapStrings (root: ''
        mkdir -p $out
        cp -r --no-preserve=mode ${
          builtins.path {
            path = root;
            name = "scripts";
          }
        }/. $out/
      '') (lib.filter builtins.pathExists roots)
    );

    git-hooks.hooks = lib.mkMerge (
      [
        (hooks "pre-commit" "check")
        (hooks "pre-push" "test")
      ]
      ++ map (stage: hooks stage "git/${stage}") gitStages
    );

    tasks = lib.mapAttrs' (
      name: package:
      lib.nameValuePair "github:${name}" {
        exec = lib.getExe package;
        status = ''[ -z "''${GITHUB_ACTIONS:-}" ]'';
        before = [ "devenv:enterTest" ];
      }
    ) (scripts "github");
  };
}
