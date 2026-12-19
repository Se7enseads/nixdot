{
  inputs,
  self,
  ...
}: {
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];

  flake.homeModules.core = {
    imports = with self.homeModules; [
      shell
    ];

    manual = {
      html.enable = false;
      json.enable = false;
    };

    home.stateVersion = "27.05";
  };
}
