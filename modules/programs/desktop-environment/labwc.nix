{config, ...}: {
  modules.labwc.nixos = {pkgs, ...}: {
    imports = with config.modules; [
      wayland.nixos
      clipboard-wayland.nixos
      nautilus.nixos
    ];

    environment.systemPackages = with pkgs; [
      labwc
      xwayland-satellite
      libnotify
    ];

    services.displayManager = {
      sessionPackages = [pkgs.labwc];
    };

    xdg.portal.enable = true;
    xdg.portal.configPackages = [
      pkgs.labwc
    ];
  };
}
