{
  modules.obs-studio.nixos = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      obs-studio
    ];
  };
}
