{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      extraSpecialArgs = {inherit self inputs;};
      overwriteBackup = true;
      backupFileExtension = "bak.hm";
      useGlobalPkgs = true;
      useUserPackages = true;
      verbose = true;
    };
  };
}
