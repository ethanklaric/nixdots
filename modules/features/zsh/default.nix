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
      fzf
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

    programs.atuin = {
      enable = true;
      enableZshIntegration = true;
      flags = ["--disable-up-arrow"];
      settings = {
        style = "auto";
        invert = true;
        history_filter = [
          "^builtin"
        ];
        enter_accept = true;
        keymap_mode = "vim-insert";
      };
    };

    environment.systemPackages = with pkgs; [
      # replacements
      eza # ls
      bat # cat
      zoxide # cd
      ripgrep # grep
      fd # find

      jq
      dust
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
        l = "eza --git-ignore";
        ls = "eza --git-ignore";
        ll = "eza -l --git-ignore";
        la = "eza -la --git-ignore";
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
        eval "$(${lib.getExe pkgs.devenv} hook zsh)"
        eval "$(${lib.getExe pkgs.zoxide} init zsh)"
        source <(${self'.packages.fzf}/bin/fzf --zsh)

        if command -v ${lib.getExe pkgs.nix-your-shell} > /dev/null; then
          ${lib.getExe pkgs.nix-your-shell} -- zsh | source /dev/stdin
        fi

        if [[ -n $GHOSTTY_RESOURCES_DIR ]]; then
          source "$GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration"
        fi

        # sops decryption using the SSH host key
        sops() {
          local age_key
          age_key=$(sudo ${lib.getExe pkgs.ssh-to-age} -private-key -i /etc/ssh/ssh_host_ed25519_key) || return 1

          sudo env SOPS_AGE_KEY="$age_key" \
          ${lib.getExe pkgs.sops} "$@"
        }

        bindkey '^R' atuin-search
      '';
    };

    packages.ohMyPosh = inputs.wrappers.wrappers.oh-my-posh.wrap {
      inherit pkgs;
      configFile = ./config.toml;
    };
  };
}
