{...}: {
  flake.nixosModules.benillaConfiguration = {...}: {
    imports = [
      ./_hardware-configuration.nix
    ];

    networking.hostName = "benilla";
  };
}
