{config, ...}: {
  modules.neovim-nvf.nixos = {
    imports = with config.modules; [
      nvf-temp.nixos
      nvf-rust.nixos
      nvf-qt.nixos
      nvf-nix.nixos
      nvf-vhdl.nixos
      nvf-python.nixos
      # nvf-java.nixos #broken
    ];
  };
}
