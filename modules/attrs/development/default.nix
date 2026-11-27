{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.development = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      git
      neovim
      zsh
    ];
  in {
    imports = modules;

    environment.systemPackages = with pkgs; [
      lazygit
    ];
  });
}
