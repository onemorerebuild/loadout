# A hook that runs a check with cargo, in every workspace of the repository.
{
  config,
  lib,
  pkgs,
}:
{
  name,
  files,
  text,
  packages ? [ ],
  stage ? "pre-push",
}:
let
  check = pkgs.writeShellApplication {
    inherit name text;
    runtimeInputs = [
      config.languages.rust.toolchainPackage
      pkgs.stdenv.cc
    ]
    ++ packages;
  };

  everywhere = pkgs.writeShellApplication {
    name = "everywhere";
    runtimeInputs = [ pkgs.git ];
    text = builtins.readFile ./everywhere.sh;
  };
in
{
  enable = true;
  stages = [ stage ];
  entry = "${lib.getExe everywhere} ${lib.getExe check}";
  extraPackages = packages;
  pass_filenames = false;
  inherit files;
}
