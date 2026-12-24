# Not in nixpkgs, so taken from where Microsoft publishes it.
pkgs:
pkgs.runCommand "PSScriptAnalyzer-1.25.0"
  {
    src = pkgs.fetchurl {
      name = "psscriptanalyzer.zip";
      url = "https://www.powershellgallery.com/api/v2/package/PSScriptAnalyzer/1.25.0";
      hash = "sha256-FOY0yCjrmO+59AspGLqQ8TntXszfZjoqdHc22ZaZXWA=";
    };
    nativeBuildInputs = [ pkgs.unzip ];
  }
  ''
    unzip -q "$src" -d "$out"
  ''
