{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.yazi = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [
      self'.packages.yazi
    ];
  });

  perSystem = {pkgs, ...}: {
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
  };
}
