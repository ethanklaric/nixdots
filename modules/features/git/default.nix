{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.git = moduleWithSystem ({self', ...}: {
    programs.git = {
      enable = true;
      package = self'.packages.git;
    };
  });

  perSystem = {pkgs, ...}: {
    packages.git = inputs.wrappers.wrappers.git.wrap {
      inherit pkgs;

      settings = {
        user = {
          email = "ethanklaric02@gmail.com";
          name = "Ethan";
        };

        init.defaultBranch = "main";
        core.editor = "nvim";
      };
    };
  };
}
