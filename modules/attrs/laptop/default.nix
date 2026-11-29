{
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.laptop = moduleWithSystem ({...}: let
    modules = with self.nixosModules; [
      core
      greetd
      upower

      gnome
      mango
      noctalia-shell
      theming

      ghostty
      zen-browser
    ];
  in {
    imports = modules;
  });
}
