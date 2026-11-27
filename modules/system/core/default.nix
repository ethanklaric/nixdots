{self, ...}: {
  flake.nixosModules.core = {pkgs, ...}: let
    modules = with self.nixosModules; [
      nix-settings
      locale
      user
      bootloader
      networking
    ];
  in {
    imports = modules;

    programs.git.enable = true;

    environment.systemPackages = with pkgs; [
      vim
      wget
    ];
  };
}
