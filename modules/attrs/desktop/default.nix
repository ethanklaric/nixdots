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
      gdm
      audio
      sops

      #gnome
      mango
      noctalia-shell
      theming

      ghostty
      zen-browser

      zathura

      localsend
    ];
  in {
    imports = modules;

    services.gnome.gnome-keyring.enable = true;

    environment.systemPackages = with pkgs;
      [
        proton-pass
        foliate
      ]
      ++ (
        with unstablePkgs; [
          cliamp
        ]
      )
      ++ (
        with unfreePkgs; [
          spotify
          vesktop
        ]
      );
  });
}
