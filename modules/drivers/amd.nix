# AMD GPU support: Mesa/Vulkan, OpenCL, and early KMS for the boot splash.
# CPU-only concerns live in amd-cpu.nix, which headless hosts import alone.
{ ... }:

{
  imports = [ ./amd-cpu.nix ];

  hardware.graphics.enable = true;

  services.xserver.videoDrivers = [ "amdgpu" ];

  boot.initrd.kernelModules = [ "amdgpu" ];

  boot.kernelParams = [
    "amdgpu.gpu_recovery=1"
  ];

  hardware.amdgpu.opencl.enable = true;

  environment.variables.AMD_VULKAN_ICD = "RADV";
}
