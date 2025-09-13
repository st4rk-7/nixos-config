{ pkgs, ... }:

let
  # !! CHOOSE YOUR DESKTOP ENVIRONMENT HERE !!
  # Set to "wayland" or "x11"
  desktopEnvironment = "wayland";
  cursorTheme = { name = "Bibata-Modern-Ice"; package = pkgs.bibata-cursors; };

in
{
  imports = [
    ./apps
  ] ++ (
    # Conditionally import the correct desktop configuration
    if desktopEnvironment == "wayland" then [ ./wayland ]
    else if desktopEnvironment == "x11" then [ ./x11 ]
    else [ ]
  );

  # Common settings for both Wayland and X11
  home = {
    sessionVariables = {
      GTK_USE_PORTAL = "1";
      NIXOS_OZONE_WL = "1";
      QT_SCALE_FACTOR = "1";
      __GR_VRR_ALLOWED = "0";
      __GR_GSYNC_ALLOWED = "0";
      DISABLE_QT5_COMPAT = "0";
      _JAVA_AWT_WM_NONREPARENTING = "1";
      QT_AUTO_SCREEN_SCALE_FACTOR  = "1";
      QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    };
    pointerCursor = {
      size = 22;
      gtk.enable = true;
      inherit (cursorTheme) name package;
    };
  };

  gtk = {
    enable = true;
    font.name = "Ubuntu Nerd Font";
    theme = {
      name = "WhiteSur-Dark";
      package = pkgs.whitesur-gtk-theme;
    };
    iconTheme = {
      name = "WhiteSur";
      package = pkgs.whitesur-icon-theme;
    };
  };

  qt.enable = true;
  qt.platformTheme.name = "qtct";
}
