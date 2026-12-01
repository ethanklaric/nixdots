{...}: {
  flake.nixosModules.bootloader = {pkgs, ...}: {
    boot = {
      loader = {
        timeout = 2;
        efi = {
          canTouchEfiVariables = true;
        };

        grub = {
          efiSupport = true;
          device = "nodev";
          useOSProber = true;
          default = "saved";
        };
      };

      kernelPackages = pkgs.linuxPackages_latest;
    };
  };
}
