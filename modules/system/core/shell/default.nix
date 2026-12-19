{self, ...}: {
  flake.nixosModules.shell = {pkgs, ...}: {
    imports = with self.nixosModules; [
      fish
    ];

    environment.systemPackages = with pkgs; [
      bat
      bat-extras.batgrep
      bat-extras.batman
      bat-extras.batdiff
      bat-extras.prettybat
      bat-extras.batwatch
    ];

    programs = {
      atuin = {
        enable = true;
        enableFishIntegration = true;
        enableBashIntegration = true;
        flags = ["--disable-up-arrow"];
      };

      zoxide = {
        enable = true;
        enableFishIntegration = true;
        enableBashIntegration = true;
      };
    };
  };
}
