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

    services.openssh = {
      enable = true;
      hostKeys = [
        {
          path = "/etc/ssh/ssh_host_ed25519_key";
          type = "ed25519";
        }
      ];
    };

    environment.systemPackages = with pkgs; [
      vim
      wget
    ];
  };
}
