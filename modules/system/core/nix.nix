{inputs, ...}: {
  flake.nixosModules.nix = {
    programs = {
      tack.enable = true;
      nh.enable = true;
      devenv.enable = true;
    };

    nixpkgs.overlays = [
      inputs.self.overlays.additions
      inputs.self.overlays.modifications
      inputs.self.overlays.stable-packages
    ];

    nix = {
      settings = {
        experimental-features = ["nix-command" "flakes"];
        substituters = [
          "https://cache.nixos.org?priority=10"
          "https://hyprland.cachix.org"
          "https://nix-community.cachix.org"
          "https://winapps.cachix.org"
          "https://niri.cachix.org"
          "https://vicinae.cachix.org"
          "https://noctalia.cachix.org"
          "https://cache.manic.systems"
        ];

        trusted-public-keys = [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "winapps.cachix.org-1:HI82jWrXZsQRar/PChgIx1unmuEsiQMQq+zt05CD36g="
          "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
          "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
        ];
      };
      extraOptions = ''
        !include /etc/nix/github-token.conf
        warn-dirty = false
      '';
    };
    nixpkgs.config.allowUnfree = true;
  };
}
