{
  modules.foot = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        foot
      ];
    };

    home = {
      programs.foot.enable = true;
    };
  };
}
