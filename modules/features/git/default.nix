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

    programs.ssh.extraConfig = ''
      Host github.com
        IdentityFile /run/secrets/git/private-key
        IdentitiesOnly yes
    '';
  });

  perSystem = {pkgs, ...}: {
    packages.git = inputs.wrappers.wrappers.git.wrap {
      inherit pkgs;

      settings = {
        user = {
          email = "ethanklaric02@gmail.com";
          name = "Ethan";
        };

        url = {
          "git@github.com:".insteadOf = "https://github.com/";
        };

        init.defaultBranch = "main";
        core.editor = "nvim";

        push = {
          default = "simple";
          autoSetupRemote = true;
        };

        pull.rebase = true;
        rebase.autoStash = true;

        fetch.prune = true;
      };
    };
  };
}
