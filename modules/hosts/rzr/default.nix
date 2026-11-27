{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.rzr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      rzrConfiguration
      laptop
      development
    ];
  };
}
