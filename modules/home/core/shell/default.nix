{self, ...}: {
  flake.homeModules.shell = {
    imports = with self.homeModules; [
      fastfetch
      fish
      starship
    ];
  };
}
