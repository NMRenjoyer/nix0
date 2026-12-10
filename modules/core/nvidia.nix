{
  config,
  lib,
  settings,
  ...
}: let
  cfg = settings.nvidia or {};
  powerCfg = cfg.powerManagement or {};
  primeCfg = cfg.prime or {};
  offloadCfg = primeCfg.offload or {};
  branch = cfg.branch or "stable";
  enabled = cfg.enable or false;
  offloadEnabled = offloadCfg.enable or false;

  pkg =
    if branch == "legacy_580"
    then config.boot.kernelPackages.nvidiaPackages.legacy_580
    else config.boot.kernelPackages.nvidiaPackages.${branch};
in
  lib.mkIf enabled {
    boot.blacklistedKernelModules = ["nouveau"];

    services.xserver.videoDrivers = ["nvidia"];

    environment.sessionVariables = lib.mkIf (lib.elem "nvidia" config.services.xserver.videoDrivers) (
      {
        SWAY_UNSUPPORTED_GPU = "true";
        WLR_NO_HARDWARE_CURSORS = "1";
      }
      // lib.optionalAttrs (cfg.forceVaapiDriver or false) {
        LIBVA_DRIVER_NAME = "nvidia";
      }
    );

    systemd.tmpfiles.rules = lib.mkIf config.hardware.nvidia.powerManagement.enable [
      "d /var/lib/nvidia-vram 0700 root root -"
    ];

    hardware.nvidia = {
      branch = cfg.branch or "stable";
      open = cfg.open or false;
      modesetting.enable = true;
      nvidiaSettings = false;

      moduleParams.nvidia = lib.mkIf config.hardware.nvidia.powerManagement.enable {
        NVreg_TemporaryFilePath = "/var/lib/nvidia-vram";
      };

      powerManagement = {
        enable = powerCfg.enable or false;
        finegrained = powerCfg.finegrained or false;
      };

      prime = lib.mkIf offloadEnabled {
        intelBusId = primeCfg.intelBusId or "";
        amdgpuBusId = primeCfg.amdgpuBusId or "";
        nvidiaBusId = primeCfg.nvidiaBusId or "";

        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
    };
  }
