{
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.desktop = moduleWithSystem ({
    pkgs,
    unstablePkgs,
    unfreePkgs,
    ...
  }: let
    modules = with self.nixosModules; [
      core
      greetd
      audio
      sops

      #gnome
      mango
      noctalia-shell
      theming

      ghostty
      zen-browser

      localsend
    ];
  in {
    imports = modules;

    environment.systemPackages = with pkgs;
      []
      ++ (
        with unstablePkgs; [
          cliamp
        ]
      )
      ++ (
        with unfreePkgs; [
          (discord-canary.override {withVencord = true;})
        ]
      );
  });
}
