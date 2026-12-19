{self, ...}: {
  flake.nixosModules.anchood = {pkgs, ...}: {
    users.users.anchood = {
      isNormalUser = true;
      shell = pkgs.fish;
      extraGroups = ["wheel" "root"];
      initialPassword = "anchood";
    };
    home-manager.users.anchood = {
      home = {
        sessionVariables = {
          EDITOR = "nvim";
          DOTFILES = "$HOME/.dotfiles";
          TACK_NIX_CONF_TOKENS = 1;
        };

        sessionPath = [
          "$HOME/.local/bin"
        ];
      };

      imports = with self.homeModules; [
        core
      ];
    };
  };
}
