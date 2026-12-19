{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.tiramisu = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.tiramisuConfiguration

      ./_hardware-configuration.nix
    ];
  };
}
