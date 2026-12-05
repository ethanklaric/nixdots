{
  inputs,
  moduleWithSystem,
  ...
}: let
  nvfConfig = {
    options = {
      number = true;
      relativenumber = true;
      tabstop = 2;
      shiftwidth = 2;
      scrolloff = 6;
      wrap = false;
    };
    undoFile.enable = true;
    clipboard = {
      enable = true;
      registers = "unnamedplus";
      providers.wl-copy.enable = true;
    };

    autopairs.nvim-autopairs.enable = true;
    comments.comment-nvim.enable = true;
    utility = {
      auto-indent-nvim.enable = true;
      mkdir.enable = true;
      smart-splits.enable = true;
      smart-paste-nvim.enable = true;
      surround.enable = true;
      yazi-nvim.enable = true;
    };

    visuals = {
      blink-indent.enable = true;
      fidget-nvim.enable = true;
    };

    telescope.enable = true;
    git.enable = true;

    autocomplete.blink-cmp.enable = true;

    binds = {
      cheatsheet.enable = true;
      hardtime-nvim.enable = true;
      whichKey.enable = true;
    };

    dashboard.alpha = {
      enable = true;
      theme = "theta"; # dashboard - startify - theta
    };

    lsp = {
      enable = true;
      formatOnSave = true;
    };

    languages = {
      enableFormat = true;
      enableTreesitter = true;

      nix = {
        enable = true;
        lsp.servers = ["nixd"];
      };

      toml.enable = true;
      yaml.enable = true;
    };

    formatter = {
      conform-nvim = {
        enable = true;
      };
    };

    theme = {
      enable = true;
      name = "mellow";
      #style = "dragon";
      transparent = true;
    };

    statusline.lualine.enable = true;
  };
in {
  flake.nixosModules.neovim = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [self'.packages.nvim];
  });

  perSystem = {pkgs, ...}: {
    packages.nvim =
      (
        inputs.nvf.lib.neovimConfiguration {
          inherit pkgs;

          modules = [{config.vim = nvfConfig;}];
        }
      ).neovim;
  };
}
