{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.benilla = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      benillaConfiguration
      nvidia
      bluetooth

      desktop
      development
      gaming
    ];
  };
}
