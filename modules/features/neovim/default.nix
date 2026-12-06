{
  inputs,
  moduleWithSystem,
  ...
}: let
in {
  flake.nixosModules.neovim = moduleWithSystem ({
    self',
    pkgs,
    ...
  }: {
    environment.systemPackages = [
      self'.packages.nvim
      (pkgs.writeShellScriptBin "nvim-dev" ''
        exec ${self'.packages.nvim-dev}/bin/nvim "$@"
      '')
    ];
  });

  perSystem = {pkgs, ...}: let
    base = [./_base.nix];

    development = [
      ./_base.nix
      ./_development.nix
    ];

    mkNvim = modules:
      (inputs.nvf.lib.neovimConfiguration {
        inherit pkgs modules;
      }).neovim;
  in {
    packages = {
      nvim = mkNvim base;
      nvim-dev = mkNvim development;
    };
  };
}
