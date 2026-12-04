{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.development = moduleWithSystem ({pkgs, ...}: let
    modules = with self.nixosModules; [
      zsh
      git
      neovim
      tmux
    ];
  in {
    imports = modules;

    environment.systemPackages = with pkgs; [
      devenv
      lazygit
    ];
  });
}
