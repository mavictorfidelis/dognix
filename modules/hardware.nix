{ ... }:

{
  # Intel
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
  hardware.cpu.intel.updateMicrocode = true;
  services.thermald.enable = true;

  # 32 bit graphics
  hardware.graphics.enable32Bit = true;
}
