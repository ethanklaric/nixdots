{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.ghostty = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [self'.packages.ghostty];
  });

  perSystem = {pkgs, ...}: {
    packages.ghostty = inputs.wrappers.wrappers.ghostty.wrap {
      inherit pkgs;

      settings = {
        font-size = 12;
        theme = "Mellow";
        window-decoration = false;
        background-opacity = 0.9;
        background-blur = 20;
      };
    };
  };
}
