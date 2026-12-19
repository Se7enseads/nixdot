{
  flake.nixosModules.security = {
    config,
    lib,
    ...
  }: {
    security = {
      sudo = {
        enable = !config.security.doas.enable;
        execWheelOnly = true;
      };

      doas = {
        enable = true;
        wheelNeedsPassword = true;
        extraRules = [
          {
            keepEnv = true;
            persist = true;
            users = ["anchood"];
          }
        ];
      };
    };

    environment.shellAliases = {
      sudo = lib.mkIf config.security.sudo.enable "doas";
    };
  };
}
