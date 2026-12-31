{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.yazi = moduleWithSystem ({
    pkgs,
    self',
    ...
  }: {
    environment.systemPackages = [
      self'.packages.yazi

      (pkgs.makeDesktopItem {
        name = "yazi-ghostty";
        desktopName = "Yazi Ghostty";
        exec = "${self'.packages.yazi-ghostty}/bin/yazi-ghostty %F";
        terminal = false;
        categories = ["System" "FileManager"];
        mimeTypes = ["inode/directory"];
      })
    ];

    xdg.mime.defaultApplications = {
      "inode/directory" = "yazi-ghostty.desktop";
    };
  });

  perSystem = {
    pkgs,
    self',
    ...
  }: {
    packages.yazi = inputs.wrappers.wrappers.yazi.wrap {
      inherit pkgs;

      plugins = with pkgs.yaziPlugins; {
        smart-enter = smart-enter;
        git = git;
      };

      initLua = ''
        require("smart-enter"):setup {
          open_multi = true,
        }
        require("git"):setup {
         -- Order of status signs showing in the linemode
         order = 1500,
        }
      '';

      settings = {
        yazi = {
          plugin.prepend_fetchers = [
            {
              url = "*";
              run = "git";
              group = "git";
            }
            {
              url = "*/";
              run = "git";
              group = "git";
            }
          ];
        };

        keymap = {
          mgr.prepend_keymap = [
            {
              on = "l";
              run = "plugin smart-enter";
              desc = "Enter the child directory, or open the file";
            }
          ];
        };
      };
    };

    packages.yazi-ghostty = pkgs.writeShellApplication {
      name = "yazi-ghostty";

      runtimeInputs = [
        self'.packages.ghostty
        self'.packages.yazi
      ];

      text = ''
        exec ghostty --class=yazi --title="YaziFM" -e yazi "$@"
      '';
    };
  };
}
