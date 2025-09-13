{ pkgs, ... }: {
  home.sessionVariables = {
    BROWSER = "firefox";
  };

  programs.firefox = {
    enable = true;
    # Use the standard firefox package, suitable for X11/DWM
    package = pkgs.firefox;
    profiles.default = import ./profiles pkgs;
  };
}