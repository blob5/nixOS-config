# AMD CPU support: sensor and MSR access plus redistributable firmware.
# Safe to import on headless AMD hosts that do not need the GPU stack.
{ ... }:

{
  hardware.enableRedistributableFirmware = true;

  boot.initrd.kernelModules = [
    "zenpower"
    "msr"
  ];
}
