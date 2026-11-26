{
  config,
  lib,
  inputs,
  ...
}: let
  inherit
    (lib)
    # mkDefault
    mkIf
    ;
in {
  configurations.users.kai = _: {
    imports = with config.modules; [
      kai

      # == user groups
      networkmanager
      admin
      pipewire
      serial
      adb

      # firefox
      zen-browser
      # tor-browser
      obsidian
      clipboard-wayland

      # messaging
      nixcord
      ms-teams
      signal

      # == secrets
      keepass
      github-secrets

      # == shell
      tmux
      zoxide
      shell-utils
      ssh-agent

      # == theming
      cursor-rose-pine
      fonts
      stylix
      stylix-fonts
      stylix-icons
      stylix-colours
      stylix-fuzzel
      stylix-kitty

      # == home-manager config
      alacritty
      kitty
      foot

      fuzzel
      yazi
      okular
      stasis-framework

      # ==
      home-manager
    ];
  };

  modules.kai = {
    nixos = {
      imports = [inputs.sops-nix.nixosModules.sops];
      sops = {
        age.keyFile = "/home/kai/.config/sops/age/keys.txt";
        age.generateKey = true;
        defaultSopsFile = "${inputs.nix-secrets}/secrets.yaml";
        validateSopsFiles = false;
      };
    };

    user = {
      initialPassword = "password";
    };
  };
}
