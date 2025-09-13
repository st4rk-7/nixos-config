# This file defines an overlay to build your custom suckless tools.
final: prev: {
  st4rk-suckless = {
    dwm = prev.stdenv.mkDerivation {
      pname = "dwm-st4rk";
      version = "git";
      src = ./src/dwm;
      buildInputs = with prev; [ xorg.libX11 xorg.libXinerama xorg.libXft ];
      installPhase = ''
        make PREFIX=$out install
      '';
    };
    dmenu = prev.stdenv.mkDerivation {
      pname = "dmenu-st4rk";
      version = "git";
      src = ./src/dmenu;
      buildInputs = with prev; [ xorg.libX11 xorg.libXinerama xorg.libXft ];
      installPhase = ''
        make PREFIX=$out install
      '';
    };
    dwmblocks = prev.stdenv.mkDerivation {
      pname = "dwmblocks-st4rk";
      version = "git";
      src = ./src/dwmblocks;
      buildInputs = with prev; [ xorg.libX11 ];
      installPhase = ''
        make PREFIX=$out install
      '';
    };
    st = prev.stdenv.mkDerivation {
      pname = "st-st4rk";
      version = "git";
      src = ./src/st;
      buildInputs = with prev; [ xorg.libX11 xorg.libXft ];
      installPhase = ''
        make PREFIX=$out install
      '';
    };
    slock = prev.stdenv.mkDerivation {
      pname = "slock-st4rk";
      version = "git";
      src = ./src/slock;
      buildInputs = with prev; [ xorg.libX11 ];
      installPhase = ''
        make PREFIX=$out install
      '';
    };
  };
}