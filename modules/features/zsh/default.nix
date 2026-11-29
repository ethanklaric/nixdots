{
  inputs,
  moduleWithSystem,
  self,
  ...
}: {
  flake.nixosModules.zsh = moduleWithSystem ({
    pkgs,
    self',
    ...
  }: let
    modules = with self.nixosModules; [
      yazi
    ];
  in {
    imports = modules;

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

        lg = "lazygit";

        cat = "bat";
        man = "man -P bat";

        nsh = "nix-shell -p";
      };

      zshrc.content = ''
        export EDITOR=nvim

        eval "$(${lib.getExe self'.packages.ohMyPosh} init zsh)"
        eval "$(${lib.getExe pkgs.zoxide} init zsh)"

        if command -v ${lib.getExe pkgs.nix-your-shell} > /dev/null; then
          ${lib.getExe pkgs.nix-your-shell} -- zsh | source /dev/stdin
        fi
      '';
    };

    packages.ohMyPosh = inputs.wrappers.wrappers.oh-my-posh.wrap {
      inherit pkgs;
      configFile = ./config.toml;
    };
  };
}
