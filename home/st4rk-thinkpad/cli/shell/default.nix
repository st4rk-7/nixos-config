{ pkgs, ... }:
{
  imports = [
    ./nushell.nix
    ./starship.nix
  ];

  programs = {
    bash = import ./bash.nix pkgs;
  };
}
