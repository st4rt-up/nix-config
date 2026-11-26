{
  inputs,
  config,
  ...
}: {
  modules.de-niri = {
    nixos = {pkgs, ...}: {
      imports = with config.modules; (map (m: m.nixos) [
        niri
        # quickshell
        stasis-niri
        icons-papirus
      ]);

      environment.systemPackages =
        [
          # inputs.quickshell.packages."${pkgs.stdenv.hostPlatform.system}".default
          inputs.qml-niri.packages."${pkgs.stdenv.hostPlatform.system}".quickshell
        ]
        ++ (with pkgs; [
          brightnessctl
          libnotify
        ]);
      services.upower.enable = true;
    };

    # home = {};
  };
}
