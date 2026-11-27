{...}: {
  flake.nixosModules.rzrConfiguration = {...}: {
    imports = [
      ./_hardware-configuration.nix
    ];

    networking.hostName = "rzr";
  };
}
