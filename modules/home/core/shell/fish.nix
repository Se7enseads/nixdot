{
  flake.homeModules.fish = {
    programs.fish = {
      enable = true;
      functions = {
        __fish_command_not_found_handler = {
          body = "__fish_default_command_not_found_handler $argv[1]";
          onEvent = "fish_command_not_found";
        };

        ghc = "gh repo create";
        mc = "mkdir $argv[1] && cd $argv[1]";
        shen = "nix shell nixpkgs#$argv[1]";
        shex = "nix shell $argv[1]";
        run = "nix run nixpkgs#$argv[1]";
        rux = "nix run $argv[1]";

        system = ''
          clear
          nh os switch -t
        '';

        up = ''
          if update
            if gum confirm "Update system?"
              system
            end
          end
        '';
      };
    };
  };
}
