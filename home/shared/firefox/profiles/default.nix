pkgs: let
  # Fetches the FF-ULTIMA theme from GitHub.
  # For a stable build, uncomment 'rev' and add a specific commit hash.
  ff-ultima = builtins.fetchGit {
    url = "https://github.com/soulhotel/FF-ULTIMA.git";
    ref = "main";
    # rev = "PASTE_COMMIT_HASH_HERE";
  };

  # Fetches the Betterfox configuration file.
  # You MUST replace the sha256 hash below with the correct one.
  betterfox-user-js = builtins.fetchurl {
    url = "https://raw.githubusercontent.com/yokoffing/Betterfox/main/user.js";
    sha256 = "0zv2p0q8z05qjxqcn0h8yv3p9q4g89z6k4qymk9qgq8d7k2d6pqc"; # <-- IMPORTANT: Replace this hash
  };

in {
  # Applies the FF-ULTIMA theme
  userChrome = builtins.readFile "${ff-ultima}/chrome/userChrome.css";
  userContent = builtins.readFile "${ff-ultima}/chrome/userContent.css";

  # Loads all the Betterfox settings
  extraConfig = builtins.readFile betterfox-user-js;
}