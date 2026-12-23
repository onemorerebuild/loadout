{
  imports = [
    ./ci.nix
    ./gitignore.nix
    ./guard.nix
  ];

  cachix.enable = false;

  tasks = {
    "guard:done".before = [ "check:done" ];
    "check:done".before = [ "build:done" ];
    "build:done".before = [ "test:done" ];
    "test:done".before = [ "devenv:enterTest" ];
    "publish:done".after = [ "devenv:enterTest" ];
  };
}
