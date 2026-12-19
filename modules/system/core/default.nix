{self, ...}: {
  flake.nixosModules.core = {
    imports = with self.nixosModules; [
      boot
      git
      locale
      networking
      nix
      packages
      security
      shell
    ];

    system.stateVersion = "27.05";
  };
}
