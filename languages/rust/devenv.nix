{
  languages = {
    rust = {
      enable = true;
      components = [
        "rustc"
        "cargo"
        "clippy"
        "rustfmt"
      ];
      # The gcc that every shell has can link too, and clang is 1.5 GB.
      clangLinker.enable = false;
    };
    # devenv turns this on for the linker, and it brings a debugger and more.
    c.enable = false;
  };

  gitignore = [
    "*.pending-snap"
    "*.snap.new"
    "target"
  ];
}
