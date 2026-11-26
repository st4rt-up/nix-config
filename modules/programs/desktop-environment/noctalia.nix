{inputs, ...}: {
  modules.noctalia = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        # noctalia
        inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      #
    };

    /*
    home = {
      imports = [ inputs.noctalia.homeModules.default ];

      programs.noctalia = {
        enable = true;
      };
    };
    */
  };
}
