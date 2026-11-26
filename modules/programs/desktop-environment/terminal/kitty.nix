{
  modules.kitty = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kitty
      ];
    };

    home = {
      programs.kitty = {
        enable = true;
        settings = {
          # ==== CURSOR SETTINGS
          cursor_trail = 1;
          cursor_trail_decay = "0.05 0.1";
          # cursor = "#ffffff";
          # cursor_shape = "beam";
        };
      };
    };
  };

  modules.stylix-kitty = {
    home = _: {
      programs.kitty = {
        settings = {
          text_composition_strategy = "legacy";
        };
      };

      stylix.targets.kitty = {
        fonts.override = {
          # sansSerif = config.stylix.fonts.monospace;
          serif.name = "iMWritingMono Nerd Font Propo Regular";
          sizes.terminal = 10;
        };
      };
    };
  };
}
