{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  packages = [
    inputs.sirno.packages.${pkgs.system}.default
    pkgs.git
  ];

  enterShell = ''
    echo ""
    echo "Development environment loaded!"
    echo "sirno: $(sirno --version 2>/dev/null || echo 'available')"
  '';
}
