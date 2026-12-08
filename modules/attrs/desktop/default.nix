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

      localsend
    ];
  in {
    imports = modules;

    services.gnome.gnome-keyring.enable = true;
    #security.pam.services.gdm.enableGnomeKeyring = true;

    environment.systemPackages = with pkgs;
      [
        proton-pass
      ]
      ++ (
        with unstablePkgs; [
          cliamp
        ]
      )
      ++ (
        with unfreePkgs; [
          vesktop
        ]
      );
  });
}
