{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.tmux = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [
      self'.packages.tmux
    ];
  });

  perSystem = {pkgs, ...}: {
    packages.tmux = inputs.wrappers.wrappers.tmux.wrap {
      inherit pkgs;

      plugins = with pkgs.tmuxPlugins; [
        vim-tmux-navigator
        tmux-fzf
        minimal-tmux-status

        tmux-which-key
      ];

      escapeTime = 0;
      historyLimit = 5000;
      terminal = "screen-256color";
    };
  };
}
