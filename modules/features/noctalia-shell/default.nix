{inputs, ...}: {
  flake.nixosModules.noctalia-shell = {...}: {
    imports = [
      inputs.noctalia.nixosModules.default
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
      #recommendedServices.enable = true;
    };
  };
}
