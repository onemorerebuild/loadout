{ pkgs, ... }:
{
  packages = [ pkgs.gitleaks ];

  tasks."guard:gitleaks" = {
    exec = ''gitleaks git --log-opts="--full-history HEAD" --redact --no-banner'';
    before = [ "guard:done" ];
  };
}
