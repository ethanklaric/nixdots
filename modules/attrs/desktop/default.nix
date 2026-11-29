{
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem ({
    pkgs,
    unfreePkgs,
    ...
  }: let
    modules = with self.nixosModules; [
      core
      greetd

      #gnome
      mango
      noctalia-shell
      theming

      ghostty
      zen-browser
    ];
  in {
    imports = modules;

    environment.systemPackages =
      (with pkgs; [])
      ++ (
        with unfreePkgs; [
          (discord-canary.override {withVencord = true;})
        ]
      );
  });
}
