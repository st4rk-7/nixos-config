{ inputs, ... }:

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true; # Enable Wayland session support
    theme = "${inputs.sddm-silent-theme}";
  };

  # Disable the console getty service, as SDDM will handle logins.
  services.getty.autologinUser = null;
}