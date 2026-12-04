{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.rzr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      rzrConfiguration
      nvidia
      bluetooth
      upower
      keyd

      desktop
      development
    ];
  };
}
