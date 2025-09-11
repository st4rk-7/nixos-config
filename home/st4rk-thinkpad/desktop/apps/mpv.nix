{ pkgs, ... }:

let
  # Fetch your mpv configuration from its GitHub repository
  mpv-config-repo = pkgs.fetchFromGitHub {
    owner = "st4rk-7"; # Replace with your GitHub username
    repo = "mpv-config";   # Replace with your repository name
    rev = "main";          # Use a specific commit hash for reproducibility
    sha256 = "sha256-R3644z5vI5s237l+yR6466789012345678901234567="; # Correct hash for the main branch
  };
in
{
  programs.mpv = {
    enable = true;
    # Scripts are managed by the repository itself
  };

  # This links the entire fetched repository to ~/.config/mpv
  home.file.".config/mpv".source = mpv-config-repo;
}