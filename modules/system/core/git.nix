{
  flake.nixosModules.git = {pkgs, ...}: {
    programs.git = {
      enable = true;

      config = {
        color.ui = "auto";

        core = {
          editor = "nvim";
          excludesFile = pkgs.writeText ".gitignore" ''
            **/.cache/
            **/.idea/
            **/.~lock*
            **/.direnv/
            **/.devenv/
            **/node_modules
            **/result
            **/result-*
            **/target/
          '';
          filemode = false;
          pager = "delta";
        };

        diff = {
          algorithm = "histogram";
          tool = "nvimdiff1";
        };

        gpg.format = "ssh";
        init.defaultBranch = "main";

        merge = {
          conflictstyle = "zdiff3";
          tool = "nvimdiff2";
        };

        push.autoSetupRemote = true;

        rebase = {
          autosquash = true;
          autostash = true;
        };

        rerere.enabled = true;

        url = {
          "git@github.com:".insteadOf = ["gh:" "https://github.com/"];
          "git@github.com:Se7enseads/".insteadOf = "mine:";
        };
      };
    };

    programs.lazygit.enable = true;
  };
}
