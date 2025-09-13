{ pkgs, ... }:

{
  # Add your suckless builds as an overlay
  nixpkgs.overlays = [ (import ./suckless-overlay.nix) ];

  home = {
    # Install your custom builds and other X11 tools
    packages = with pkgs; [
      st4rk-suckless.dwm
      st4rk-suckless.dmenu
      st4rk-suckless.dwmblocks
      st4rk-suckless.slock
      st4rk-suckless.st

      # Essential X11 utilities
      xorg.xsetroot
      xorg.xinit
      xwallpaper # For setting wallpapers via setbg script
      picom # Compositor

      # Dependencies for autostart scripts
      pipewire
      unclutter-xfixes # Successor to unclutter
      dunst
      xorg.setxkbmap

      # Dependencies for custom scripts in ~/.local/bin
      fzf # For af (git alias) and other scripts
      xclip # For clipmenud
      ripgrep # Often used in fzf scripts
    ];
  };

  # This creates a "dwm" session option in your display manager (SDDM)
  services.xserver = {
    enable = true;
    displayManager.startx.enable = true;
    windowManager.dwm = {
      enable = true;
      # This is where your autostart logic goes.
      # It will be executed by ~/.xinitrc
      xsessionAutostart = /* sh */ ''
        # Update D-Bus environment for graphical apps
        dbus-update-activation-environment --all &

        # Start your custom scripts and daemons.
        # The '&' is crucial to run them in the background.
        fuz-cache &
        picom &
        pipewire &
        unclutter &
        remapd &
        file-handler &
        clipmenud &
        dunst &
        setbg ~/Pictures/Wallpapers & # This script uses xwallpaper
        battery set 50 65 &
        setxkbmap -option caps:swapescape &

        # Start the status bar.
        dwmblocks &
      '';
    };
  };
}
