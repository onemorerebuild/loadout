# The first of these files that the repository has, or null. What is in there goes before the default of a linter.
{ config, lib }:
lib.findFirst (file: builtins.pathExists (/. + config.devenv.root + "/${file}")) null
