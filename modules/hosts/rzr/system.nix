{...}: {
  flake.nixosModules.rzrConfiguration = {...}: {
    imports = [
      ./_hardware-configuration.nix
    ];

    networking.hostName = "rzr";

    services.xserver.videoDrivers = [
      "modesetting" # example for Intel iGPU; use "amdgpu" here instead if your iGPU is AMD
    ];

    hardware.nvidia.prime = {
      # allow running apps through gpu with "nvidia-offload"
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0@0:2:0";
      nvidiaBusId = "PCI:1@0:0:0";
    };
  };
}
