{
  modules.arduino-ide.nixos = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      arduino-ide
    ];
  };
}
