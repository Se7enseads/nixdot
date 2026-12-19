{
  flake.nixosModules.networking = {
    networking = {
      networkmanager.enable = true;
      wireless.enable = true; # Enables wireless support via wpa_supplicant.
    };
  };
}
