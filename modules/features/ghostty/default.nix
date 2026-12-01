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

        theme = "dark:Mellow,light:Monokai Pro Light";

        window-decoration = false;
      };
    };
  };
}
