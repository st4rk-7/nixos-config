{ pkgs, ... }:{

  imports = [ ./colors ];

  home.packages =
    let
      # A helper function to make all files in a directory executable and link them.
      mkBin = path: pkgs.linkFarm "scripts-bin" (
        pkgs.lib.mapAttrsToList (name: value: {
          name = "bin/${name}";
          path = pkgs.runCommand name { src = value; } "cp $src $out; chmod +x $out";
        }) (pkgs.lib.fileset.toFiles { root = ./bin; fileset = pkgs.lib.fileset.fromSource ./bin; })
      );
    in [ (mkBin ./bin) ];
}
