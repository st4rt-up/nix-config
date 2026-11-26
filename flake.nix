{
  description = "hello world";

  outputs = inputs:
    (inputs.nixpkgs.lib.evalModules
      {
        modules = [(inputs.import-tree ./modules)];
        specialArgs.inputs = inputs;
      }).config.flake;

  inputs = {
    # ==== Nix
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-25.11"; # update manually
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    import-tree.url = "github:vic/import-tree";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    # index for comma
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    # nix options searcher
    # optnix = {
    # url = "github:water-sucks/optnix";
    # inputs.nixpkgs.follows = "nixpkgs";
    # };

    # neovim
    nvf.url = "github:notashelf/nvf";
    nvf.inputs.nixpkgs.follows = "nixpkgs";

    # ==== secrets ====
    sops-nix.url = "github:mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    nix-secrets.url = "git+ssh://git@github.com/st4rt-up/nix-secrets.git?ref=main";
    nix-secrets.inputs = {};

    # ==== theming / gui ====
    # dynamic wayland compositor
    # hyprland = {
    # url = "github:hyprwm/Hyprland?submodules=1";
    # inputs.nixpkgs.follows = "nixpkgs";
    # };

    quickshell.url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    quickshell.inputs.nixpkgs.follows = "nixpkgs";

    qml-niri = {
      url = "github:imiric/qml-niri/main";
      # url = "github:wrldspawn/qml-niri/icon-fixes";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.quickshell.follows = "quickshell";
    };

    stasis.url = "github:saltnpepper97/stasis/main";
    stasis.inputs.nixpkgs.follows = "nixpkgs";

    noctalia.url = "github:noctalia-dev/noctalia";
    noctalia.inputs.nixpkgs.follows = "nixpkgs";

    # scrolling wayland compositor
    # niri = {
    # url = "github:sodiboo/niri-flake";
    # inputs.nixpkgs.follows = "nixpkgs";
    # };

    rose-pine-hyprcursor.url = "github:ndom91/rose-pine-hyprcursor";
    rose-pine-hyprcursor.inputs.nixpkgs.follows = "nixpkgs";

    # colours and general themeing
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # wallpaper daemon
    # awww = {
    # url = "git+https://codeberg.org/LGFae/awww";
    # inputs.nixpkgs.follows = "nixpkgs";
    # };

    # ==== apps ====
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
      inputs.home-manager.follows = "home-manager";
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord = {
      url = "github:FlameFlag/nixcord";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
  };
}
