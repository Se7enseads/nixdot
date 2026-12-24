{
  flake.homeModules.starship = {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      enableBashIntegration = true;
      settings = {
        format = "$hostname$directory$git_branch$git_status$nix_shell\n$time$character$cmd";
        right_format = "$cmd_duration";

        character = {
          success_symbol = "[➜](bold green)";
          error_symbol = "[✗](bold red)";
          vicmd_symbol = "[└>](bold yellow)";
        };

        cmd_duration = {
          min_time = 2000;
          format = "took [$duration](bold yellow)";
        };

        directory = {
          format = "[$path]($style)[$read_only]($read_only_style) ";
          style = "bold italic blue";
          read_only = "🔒";
          read_only_style = "red";
          truncate_to_repo = true;
          truncation_length = 1;
        };

        git_branch = {
          format = "on [$symbol $branch ]($style)";
          style = "bold purple";
          symbol = "";
        };

        git_status = {
          format = "$all_status$ahead_behind";
          style = "bright-white";
          ahead = "🏎️ 💨 ×\${count} ";
          behind = "🐢 ×\${count} ";
          conflicted = "⚔️ ";
          deleted = "🗑️  ×\${count} ";
          diverged = "🔱 🏎️ 💨 ×\${ahead_count} 🐢 ×\${behind_count} ";
          modified = "📝 ×\${count} ";
          renamed = "📛 ×\${count} ";
          staged = "🗃️  ×\${count} ";
          stashed = "📦 ";
          untracked = "🛤️  ×\${count} ";
        };

        hostname = {
          disabled = true;
          format = "<[$hostname]($style)>";
          style = "bold dimmed white";
          ssh_only = true;
          trim_at = "-";
        };

        nix_shell = {
          disabled = false;
          format = "via [ $state( ($name))](bold blue) ";
          impure_msg = "[impure](bold red)";
          pure_msg = "[pure](bold green)";
          unknown_msg = "[unknown](bold yellow)";
        };

        nodejs = {
          format = "via [$symbol $version]($style) ";
          style = "bold green";
          symbol = "";
          detect_extensions = ["js" "jsx" "ts" "tsx"];
          detect_files = ["package.json" "pnpm-lock.yaml" "bun.lock"];
          detect_folders = ["node_modules"];
        };

        rust = {
          format = "via [$symbol $version]($style) ";
          style = "bold red";
          symbol = "🦀";
          detect_extensions = ["rs"];
          detect_files = ["Cargo.toml"];
        };

        status = {
          disabled = true;
          format = "[$symbol$status]($style)";
          style = "bold red";
          symbol = "✖";
        };

        time = {
          disabled = false;
          format = "[✦](blue) at [$time](bold green) ";
        };
      };
    };
  };
}
