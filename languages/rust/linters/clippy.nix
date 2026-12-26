{
  config,
  lib,
  pkgs,
  ...
}:
let
  cargo = import ../shared/cargo.nix { inherit config lib pkgs; };

  rules = lib.concatLists (
    lib.attrValues {
      practice = [
        "clippy::pedantic"
        "unreachable_pub"
        "unsafe_code"
      ];
      size = [ "clippy::cognitive_complexity" ];
      names = [ "clippy::min_ident_chars" ];
      crashes = [
        "clippy::expect_used"
        "clippy::indexing_slicing"
        "clippy::panic"
        "clippy::string_slice"
        "clippy::todo"
        "clippy::unimplemented"
        "clippy::unwrap_used"
      ];
      lostErrors = [
        "clippy::let_underscore_must_use"
        "clippy::map_err_ignore"
        "clippy::unused_result_ok"
      ];
      emptyTests = [ "clippy::assertions_on_result_states" ];
      exceptions = [
        "clippy::allow_attributes"
        "clippy::allow_attributes_without_reason"
      ];
      leftovers = [ "clippy::dbg_macro" ];
    }
  );

  # Each of these asks for a comment at every function.
  exceptions = [
    "clippy::missing_errors_doc"
    "clippy::missing_panics_doc"
    "clippy::must_use_candidate"
  ];

  flags = flag: lib.concatMapStringsSep " " (lint: "${flag} ${lint}");
in
{
  git-hooks.hooks.clippy = cargo {
    name = "clippy";
    files = "\\.rs$";
    text = ''
      export CLIPPY_CONF_DIR=${./.}
      cargo clippy --locked --workspace --all-targets --all-features \
        -- -D warnings ${flags "-W" rules} ${flags "-A" exceptions}
    '';
  };
}
