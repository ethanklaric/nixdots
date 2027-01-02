{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.fzf = moduleWithSystem ({
    self',
    pkgs,
    ...
  }: {
    environment.systemPackages = [
      self'.packages.fzf
    ];

    environment.sessionVariables = {
      FZF_DEFAULT_COMMAND = "${pkgs.fd}/bin/fd --hidden --no-ignore --exclude .git --type f";

      FZF_CTRL_T_COMMAND = "${pkgs.fd}/bin/fd --hidden --no-ignore --exclude .git --type f";

      FZF_ALT_C_COMMAND = "${pkgs.fd}/bin/fd --hidden --no-ignore --exclude .git --type d";
    };
  });

  perSystem = {pkgs, ...}: let
    fzfPreview = pkgs.writeShellScript "fzf-preview" ''
      target="$1"

      if [[ -d "$target" ]]; then
        ${pkgs.eza}/bin/eza \
          --tree \
          --level=3 \
          --color=always \
          --icons=always \
          "$target"
      else
        ${pkgs.bat}/bin/bat \
          --color=always \
          --style=numbers \
          --line-range=:500 \
          "$target"
      fi
    '';
  in {
    packages.fzf =
      (inputs.wrappers.lib.evalModule ({wlib, ...}: {
        imports = [
          wlib.modules.default
        ];

        config = {
          inherit pkgs;

          package = pkgs.fzf;

          env = {
            FZF_DEFAULT_OPTS = ''
              --height=60%
              --layout=reverse
              --border=rounded
              --info=inline
              --margin=1
              --padding=1
              --cycle
              --multi
              --highlight-line
              --style=full

              # Terminal colours
              --color=fg:-1,bg:-1,fg+:-1,bg+:-1

              # Preview
              --preview '${fzfPreview} {}'
              --preview-window=right:50%:wrap
            '';
          };
        };
      })).config.wrapper;
  };
}
