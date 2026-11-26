{
  modules.freecad.nixos = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      freecad
    ];
  };
}
