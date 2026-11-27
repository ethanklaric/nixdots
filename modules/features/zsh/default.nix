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
      enableAutosuggestions = true;
      enableSyntaxHighlighting = true;
    };
    users.defaultUserShell = pkgs.zsh;

    environment.systemPackages = with pkgs; [
      eza
      bat
    ];
  });

  perSystem = {pkgs, ...}: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;

      zshAliases = {
        l = "eza";
        ls = "eza";
        ll = "eza -l";

        v = "nvim";

        cat = "bat";
      };
    };
  };
}
