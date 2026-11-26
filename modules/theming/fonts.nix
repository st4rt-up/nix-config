{
  modules.fonts = {
    home.fonts.fontconfig.enable = true;
    nixos = {pkgs, ...}: {
      fonts = {
        enableDefaultPackages = true;

        packages = with pkgs; [
          #
          dejavu_fonts

          # nerd fonts
          nerd-fonts.fira-code
          nerd-fonts.fira-mono
          nerd-fonts.im-writing
          nerd-fonts.blex-mono

          # sans serifs
          atkinson-hyperlegible
          atkinson-hyperlegible-next
          atkinson-hyperlegible-mono

          ia-writer-duospace
          ia-writer-quattro

          # serifs
          lora

          # other
          noto-fonts-monochrome-emoji
          noto-fonts-color-emoji
          font-awesome

          #jp
          ipafont
          kochi-substitute
        ];

        fontconfig = {
          enable = true;

          defaultFonts = {
            monospace = [
              "FiraCode Nerd Font"
              "IPAGothic"
            ];

            sansSerif = [
              "FiraCode Nerd Font"
              "IPAGothic"
            ];

            serif = [
              "Lora"
              "IPAPMincho"
            ];
          };
        };
      };
    };
  };
}
