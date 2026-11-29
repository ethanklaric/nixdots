{...}: {
  flake.nixosModules.gnome = {pkgs, ...}: {
    services.desktopManager.gnome.enable = true;

    environment.systemPackages = with pkgs; [
      gnomeExtensions.blur-my-shell
    ];
  };
}
