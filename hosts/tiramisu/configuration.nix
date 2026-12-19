{self, ...}: {
  flake.nixosModules.tiramisuConfiguration = {
    imports = with self.nixosModules; [
      home-manager # common host home-manager configuration

      anchood # user anchood configuration
      core
    ];
  };
}
