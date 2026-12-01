{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.mango = moduleWithSystem ({
    self',
    pkgs,
    ...
  }: {
    imports = [
      inputs.mangowm.nixosModules.mango
    ];

    programs.mango = {
      enable = true;
      package = self'.packages.mango;
    };

    security.polkit.enable = true;

    environment.systemPackages = [
      pkgs.fuzzel
    ];
  });

  perSystem = {unstablePkgs, ...}: let
  in {
    packages.mango = inputs.wrappers.wrappers.mangowc.wrap {
      pkgs = unstablePkgs;

      autostart_sh = ''
      '';

      sourcedFiles = [
        ./config/binds.conf
        ./config/appearance.conf
        ./config/monitors.conf
        ./config/rules.conf
      ];

      hotReload.enable = true;
    };
  };
}
