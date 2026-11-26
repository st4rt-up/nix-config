{config, ...}: {
  modules.de-labwc.nixos = {pkgs, ...}: {
    imports = with config.modules; (map (m: m.nixos) [
      labwc
      noctalia
      greetd

      networkmanager
    ]);

    environment.systemPackages = with pkgs; [
      libnotify
      xdg-utils
      qalculate-qt
      feh
    ];

    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
  };

  # home = {};
}
