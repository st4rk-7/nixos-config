lib: pkgs: let
  colors = import ./colors.nix;
in {
  enable = true;
  package = pkgs.foot;
  server.enable = true;
  settings = {
    colors = colors.cyberdream;

    main = {
      term = "xterm-256color";
      font = "JetBrainsMonoNerdFont:size=12"; # Your existing font
      pad = "10x10"; # Added padding for aesthetics
      shell = "${pkgs.zellij}/bin/zellij"; # Use zellij as the default shell
    };

    cursor = {
      style = "beam";
      beam-thickness = "2";
    };

    desktop-notifications = {
      # Use lib.getExe for a more robust path
      command = "${lib.getExe pkgs.libnotify} -a \${app-id} -i \${app-id} \${title} \${body}";
    };

    bell = {
      urgent = "yes";
      notify = "yes";
      command = "${lib.getExe pkgs.libnotify} bell";
      command-focused = "no";
    };

    scrollback = {
      lines = 10000; # Increased scrollback buffer
    };

    url = {
      launch = "${pkgs.xdg-utils}/bin/xdg-open \${url}";
      label-letters = "sadfjklewcmpgh";
      osc8-underline = "url-mode";
    };

    tweak.sixel = "yes"; # Enable sixel image support

    mouse.hide-when-typing = "yes";
    key-bindings = {
      scrollback-up-page = "Page_Up";
      scrollback-down-page = "Page_Down";

      # clipboard-copy = "Control+c";
      clipboard-paste = "Control+v";

      search-start = "Control+f";
    };

    # search-bindings = { };
  };
}
