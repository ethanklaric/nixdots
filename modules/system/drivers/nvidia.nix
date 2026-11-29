{...}: {
  flake.nixosModules.nvidia = {pkgs, ...}: {
    hardware.graphics.enable = true;
    services.xserver.videoDrivers = ["nvidia"];
    hardware.nvidia = {
      open = false; # true = nouveau, false = propietary
      modesetting.enable = true; # required for wayland
    };

    environment.systemPackages = with pkgs; [
      nvtopPackages.nvidia
    ];
  };
}
