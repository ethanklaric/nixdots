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

    environment.systemPackages = [
      inputs.awww.packages.${pkgs.system}.default
      pkgs.fuzzel
    ];
  });

  perSystem = {
    pkgs,
    unstablePkgs,
    ...
  }: let
    awww = inputs.awww.packages.${pkgs.system}.default;
  in {
    packages.awww = awww;

    packages.mango = inputs.wrappers.wrappers.mangowc.wrap {
      pkgs = unstablePkgs;

      autostart_sh = ''
        ${awww}/bin/awww-daemon &
      '';

      sourcedFiles = [
        ./config/binds.conf
        ./config/appearance.conf
      ];

      hotReload.enable = true;
    };
  };
}
