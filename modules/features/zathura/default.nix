{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.zathura = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [
      self'.packages.zathura
    ];
  });

  perSystem = {pkgs, ...}: {
    packages.zathura = inputs.wrappers.wrappers.zathura.wrap {
      inherit pkgs;

      settings = {
        adjust-open = "width";
        zoom-step = 50;
      };

      mappings = {
        "=" = "adjust_window best-fit";
      };
    };
  };
}
