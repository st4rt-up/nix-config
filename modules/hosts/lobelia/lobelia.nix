{
  config,
  # inputs,
  ...
}: {
  configurations.nixos.lobelia = _: {
    imports =
      (with config.modules; [
        # == system specific
        lobelia

        # == boot
        systemd-boot
        plymouth
        # quiet-boot

        # == core system
        wayland
        pipewire
        bluetooth
        fingerprint
        networkmanager

        ssh-agent
        locale
        fonts

        # == desktop environment / interface
        # de-niri
        de-labwc

        steam
        libreoffice
        media-video
        obs-studio

        # == shell
        tmux
        yazi

        # == art
        # aseprite
        # krita

        # == nix
        nh
        nix-settings
        nix-comma
        direnv

        # == dev tools
        neovim-nvf
        rust-cargo
        arduino-ide
        freecad
        # intellij
        # godot

        # == school
        # distrobox
        misc-usr-fix
        vivado-usb
      ])
      ++ (with config.configurations.users; [
        kai
      ]);
  };

  modules.lobelia.nixos = {
    imports = with config.modules; [
      lobelia-hardware.nixos
      syncthing-lobelia.nixos
    ];
  };
}
