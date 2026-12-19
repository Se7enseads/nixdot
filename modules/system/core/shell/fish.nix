{
  flake.nixosModules.fish = {pkgs, ...}: let
    updateScript = pkgs.writeShellScriptBin "update" ''
      cd $DOTFILES

      tack update

      if ! git diff --quiet .tack/pins.lock.json; then
        echo "📦 Committing pins.lock.json..."
        git commit pins.lock.json -m ":arrow_up: update on \`$(date +'%Y-%m-%d %H:%M:%S')\`"
      else
        echo "✨ Tack inputs are already up to date!"
      fi

      cd - > /dev/null
    '';
  in {
    environment.systemPackages = with pkgs;
      [
        fishPlugins.fzf-fish
        fishPlugins.done
        fishPlugins.fish-you-should-use
        fishPlugins.tide
        fishPlugins.sponge
        fishPlugins.autopair
      ]
      ++ [updateScript];

    programs = {
      fish = {
        enable = true;

        shellAliases = {
          cl = "clear";
          clf = "clear && fastfetch";
          vi = "nvim";
          ".." = "cd ..";
          "..." = "cd ../..";

          ls = "eza --color=always --icons --group-directories-first";
          la = "eza -la --color=always --icons --group-directories-first";
          ll = "eza -l --color=always --icons --group-directories-first";
          lt = "eza -aT --color=always --icons --group-directories-first";
          cat = "bat";
          man = "batman";
          grep = "batgrep";

          cp = "cp -i";
          mv = "mv -i";
          rm = "safe-rm -i";

          mkdir = "mkdir -pv";

          clean = "nh clean all --ask --keep 3";
          cleaner = "nh clean all --ask";
        };

        shellInit = ''
          set fish_greeting

          starship init fish | source
          devenv hook fish | source
        '';

        interactiveShellInit = ''
          fastfetch
        '';
      };
    };
  };
}
