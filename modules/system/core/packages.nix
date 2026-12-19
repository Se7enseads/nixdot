{
  flake.nixosModules.packages = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      eza
      fd
      gcc
      gh
      gum
      lsof
      ripgrep
      safe-rm
      tree
      unzip
      fzf
    ];
  };
}
