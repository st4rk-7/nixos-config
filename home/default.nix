inputs: { pkgs, ... }: let # Accept pkgs from flake.nix
  inherit (inputs) home-manager;

  mkHome = {
    modules,
    user ? "st4rk",
    stateVersion ? "25.05",
  }: home-manager.lib.homeManagerConfiguration { # Use the pkgs that was passed in
    inherit pkgs;
    modules = [ ./shared ] ++ modules;
    extraSpecialArgs = { inherit inputs user stateVersion; };
  };

in {
  "st4rk@thinkpad" = mkHome { modules = [ ./st4rk-thinkpad ]; };
}
