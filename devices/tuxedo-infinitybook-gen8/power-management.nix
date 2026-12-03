{ ... }:

{
  services.thermald.enable = true;
  powerManagement.powertop.enable = true;

  # Reduce timer tick interrupts for better battery life
  boot.kernelParams = [
    "usbcore.autosuspend=-1" # Prevent usb keyboard/mouse drops
    "nohz=on"
    "nohz_full=1-19" # This device has 20 cores
  ];

  # Belt-and-suspenders: keep USB devices from being set to auto by powertop
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", TEST=="power/control", ATTR{power/control}="on"
  '';
}
