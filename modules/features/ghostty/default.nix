{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.ghostty = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [
      self'.packages.ghostty
    ];
  });

  perSystem = {pkgs, ...}: {
    packages.ghostty = inputs.wrappers.wrappers.ghostty.wrap {
      inherit pkgs;

      settings = {
        command = "zsh";
        shell-integration = "zsh";

        font-family = "JetBrains Mono";
        font-size = 12;

        theme = "Mellow";
        background = "#131314";

        window-decoration = false;
        background-opacity = 0.95;
        background-blur = 20;
      };
    };
  };
}
