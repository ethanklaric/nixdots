{
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.laptop = moduleWithSystem ({...}: let
    modules = with self.nixosModules; [
      core
      gnome
      ghostty
    ];
  in {
    imports = modules;
  });
}
