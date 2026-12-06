{
  inputs,
  moduleWithSystem,
  lib,
  ...
}: let
in {
  flake.nixosModules.neovim = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [self'.packages.nvim];
  });

  perSystem = {pkgs, ...}: let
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
        smart-splits.enable = true; # tmux integration
        smart-paste-nvim.enable = true;
        yazi-nvim.enable = true;
      };

      visuals = {
        blink-indent.enable = true;
        fidget-nvim.enable = true; # notifications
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
        # enable = true;
        name = "mellow";
        transparent = true;
      };

      extraPlugins = {
        mellow.package = pkgs.vimPlugins.mellow-nvim;
        monokai-pro.package = pkgs.vimPlugins.monokai-pro-nvim;

        auto-dark-mode = {
          package = pkgs.vimPlugins.auto-dark-mode-nvim;

          setup = ''
            require("auto-dark-mode").setup({
              fallback = "dark",
              update_interval = 3000,

              set_dark_mode = function()
                vim.cmd.colorscheme("mellow")
              end,

              set_light_mode = function()
                vim.cmd.colorscheme("monokai-pro-light")
              end,
            })
          '';
        };
      };

      statusline.lualine = {
        enable = true;
        setupOpts = {
          options = {
            component_separators = "|";
            section_separators = {
              left = "";
              right = "";
            };
          };
          sections = {
            lualine_a = ["mode"];
            lualine_b = ["branch" "diff"];
            lualine_c = [
              (lib.generators.mkLuaInline "{ 'filename', path = 4 }")
            ];
            lualine_x = ["diagnostics" "filetype"];
            lualine_y = ["lsp_status"];
            lualine_z = [];
          };
        };
      };
    };
  in {
    packages.nvim =
      (
        inputs.nvf.lib.neovimConfiguration {
          inherit pkgs;

          modules = [{config.vim = nvfConfig;}];
        }
      ).neovim;
  };
}
