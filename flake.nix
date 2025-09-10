{
  description = "My Configuration Flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Overlays
    nur.url = "github:nix-community/NUR";
    niri-flake.url = "github:sodiboo/niri-flake";

    tmux-sessionx.url = "github:omerxx/tmux-sessionx";
    spicetify-nix.url = "github:gerg-l/spicetify-nix";
    sddm-silent-theme.url = "github:uiriansan/SilentSDDM";
  };

  outputs = inputs: {
    homeConfigurations = import ./home inputs;
    nixosConfigurations = import ./nixos/default.nix inputs;
  };
}
