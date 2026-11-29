{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.zsh = moduleWithSystem ({
    pkgs,
    self',
    ...
  }: {
    nixpkgs.overlays = [
      (final: prev: {
        zsh = self'.packages.zsh;
      })
    ];

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      enableBashCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
    };
    users.defaultUserShell = pkgs.zsh;

    environment.systemPackages = with pkgs; [
      eza
      bat
      zoxide
      ripgrep
      fd
      fzf
    ];
  });

  perSystem = {
    pkgs,
    self',
    lib,
    ...
  }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;

      zshAliases = {
        l = "eza";
        ls = "eza";
        ll = "eza -l";
        cd = "z";

        v = "nvim";

        cat = "bat";
        lg = "lazygit";
      };

      zshrc.content = ''
        export EDITOR=nvim

        eval "$(${lib.getExe self'.packages.ohMyPosh} init zsh)"
      '';
    };

    packages.ohMyPosh = inputs.wrappers.wrappers.oh-my-posh.wrap {
      inherit pkgs;
      configFile = ./config.toml;
    };
  };
}
