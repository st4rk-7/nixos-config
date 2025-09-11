{ lib, pkgs, ... }: {
  imports = [
    ./spicetify.nix
  ];

  programs = {
    foot = import ./foot lib pkgs;
    sioyek = import ./sioyek.nix;
    mpv = import ./mpv.nix { inherit pkgs; };
    neovide = {
      enable = true;
      settings = {
        maximized = true;
        no-multigrid = true;
      };
    };

    # obs-studio.enable = true;
  };

  home.packages = with pkgs; [
    vesktop # A custom Discord desktop app
    pavucontrol # Audio/Volume control

    # gimp        # Image Maniputation
    blender     # 3d Graphics
    libresprite # Pixel Art
  ];
}
