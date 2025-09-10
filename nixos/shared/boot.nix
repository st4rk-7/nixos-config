{ pkgs, ... }:

let
  # Fetch the theme from GitHub
  lain-grub-theme = pkgs.fetchFromGitHub {
    owner = "uiriansan";
    repo = "LainGrubTheme";
    rev = "v1.0.0"; # Use a specific tag or commit for reproducibility
    sha256 = "sha256-54U6Q04C6f3o2809u519y/jQ65G677+XQ8s+s33s9sQ=";
  };
in
{
  boot.loader.grub = {
    enable = true;
    device = "nodev"; # For EFI systems, 'nodev' is correct.
    efiSupport = true;
    useOSProber = true; # Optional: to detect other OSes like Windows
    theme = pkgs.stdenv.mkDerivation {
      name = "lain-grub-theme";
      src = lain-grub-theme;
      installPhase = ''
        mkdir -p $out/share/grub/themes
        cp -r $src $out/share/grub/themes/Lain
      '';
    };
  };
}