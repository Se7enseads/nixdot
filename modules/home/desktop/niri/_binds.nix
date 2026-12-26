{
  config,
  lib,
  pkgs,
  variables,
  ...
}: {
  programs.niri.settings.binds = with config.lib.niri.actions;
  with lib; {
    "Alt+XF86SelectiveScreenshot".action.spawn-sh = "niri msg action screenshot-window";

    "Ctrl+Alt+Delete".action.spawn-sh = "noctalia msg panel-open session";

    "Ctrl+XF86SelectiveScreenshot".action.spawn-sh = "niri msg action screenshot-screen";

    "Mod+1".action = focus-workspace 1;
    "Mod+2".action = focus-workspace 2;
    "Mod+3".action = focus-workspace 3;
    "Mod+4".action = focus-workspace 4;
    "Mod+5".action = focus-workspace 5;
    "Mod+6".action = focus-workspace 6;
    "Mod+7".action = focus-workspace 7;
    "Mod+8".action = focus-workspace 8;
    "Mod+9".action = focus-workspace 9;

    "Mod+A".action.spawn-sh = "vicinae vicinae://launch/system/browse-apps";
    # "Mod+A".action = spawn "${getExe pkgs.${variables.terminal}}" "--title" "otter-launcher" "-e" "otter-launcher";
    "Mod+Shift+A".action.spawn-sh = "vicinae toggle";
    # "Mod+Alt+V".action.spawn-sh = "noctalia-shell ipc call screenRecorder toggle";
    "Mod+B".action.spawn-sh = "nirius focus-or-spawn -a '${variables.browser}' ${variables.browser}";
    "Mod+BracketLeft".action = consume-or-expel-window-left;
    "Mod+BracketRight".action = consume-or-expel-window-right;
    "Mod+C".action = center-column;
    "Mod+Comma".action.spawn-sh = "noctalia msg settings-toggle";

    "Mod+Ctrl+1".action = move-column-to-index 1;
    "Mod+Ctrl+2".action = move-column-to-index 2;
    "Mod+Ctrl+3".action = move-column-to-index 3;
    "Mod+Ctrl+4".action = move-column-to-index 4;
    "Mod+Ctrl+5".action = move-column-to-index 5;
    "Mod+Ctrl+6".action = move-column-to-index 6;
    "Mod+Ctrl+7".action = move-column-to-index 7;
    "Mod+Ctrl+8".action = move-column-to-index 8;
    "Mod+Ctrl+9".action = move-column-to-index 9;
    "Mod+Ctrl+C".action = center-visible-columns;
    "Mod+Ctrl+D".action = move-column-to-workspace-down;
    "Mod+Ctrl+Down".action = move-window-down;
    "Mod+Ctrl+End".action = move-column-to-last;
    "Mod+Ctrl+F".action = expand-column-to-available-width;
    "Mod+Ctrl+H".action = move-column-left;
    "Mod+Ctrl+Home".action = move-column-to-first;
    "Mod+Ctrl+J".action = move-window-down;
    "Mod+Ctrl+K".action = move-window-up;
    "Mod+Ctrl+L".action = move-column-right;
    "Mod+Ctrl+Left".action = move-column-left;
    "Mod+Ctrl+R".action = reset-window-height;
    "Mod+Ctrl+Right".action = move-column-right;
    "Mod+Ctrl+U".action = move-column-to-workspace-up;
    "Mod+Ctrl+Up".action = move-window-up;

    "Mod+D".action = focus-workspace-down;
    "Mod+Down".action = focus-window-down;
    "Mod+E".action.spawn-sh = "nirius focus-or-spawn -t 'Yazi' -- ${getExe pkgs.${variables.terminal}} -e yazi";
    "Mod+End".action = focus-column-last;
    "Mod+Equal".action = set-column-width "+10%";
    "Mod+F".action = maximize-column;
    "Mod+H".action = focus-column-left;
    "Mod+Home".action = focus-column-first;
    "Mod+I".action.spawn-sh = "nirius focus-or-spawn -t 'nvim' -- ${getExe pkgs.${variables.terminal}} -e nvim";
    "Mod+J".action = focus-window-down;
    "Mod+K".action = focus-window-up;
    "Mod+L".action.spawn-sh = "noctalia msg session lock";
    "Mod+Left".action = focus-column-left;
    "Mod+Minus".action = set-column-width "-10%";

    "Mod+O" = {
      action = toggle-overview;
      repeat = false;
    };

    "Mod+P".action.spawn-sh = "keepassxc";
    "Mod+Period".action = expel-window-from-column;

    "Mod+Q" = {
      action = close-window;
      repeat = false;
    };

    "Mod+R".action = switch-preset-column-width;
    "Mod+Right".action = focus-column-right;
    "Mod+S".action.spawn-sh = "spotify_player -d";

    "Mod+Shift+Comma".action = consume-window-into-column;
    "Mod+Shift+Ctrl+Down".action = move-column-to-monitor-down;
    "Mod+Shift+Ctrl+H".action = move-column-to-monitor-left;
    "Mod+Shift+Ctrl+J".action = move-column-to-monitor-down;
    "Mod+Shift+Ctrl+K".action = move-column-to-monitor-up;
    "Mod+Shift+Ctrl+L".action = move-column-to-monitor-right;
    "Mod+Shift+Ctrl+Left".action = move-column-to-monitor-left;
    "Mod+Shift+Ctrl+Right".action = move-column-to-monitor-right;
    "Mod+Shift+Ctrl+Up".action = move-column-to-monitor-up;
    "Mod+Shift+D".action = move-workspace-down;
    "Mod+Shift+Equal".action = set-window-height "+10%";
    "Mod+Shift+F".action = fullscreen-window;
    "Mod+Shift+Minus".action = set-window-height "-10%";
    "Mod+Shift+P".action = power-off-monitors;
    "Mod+Shift+R".action = switch-preset-window-height;
    "Mod+Shift+Slash".action = show-hotkey-overlay;
    "Mod+Shift+U".action = move-workspace-up;
    "Mod+Shift+V".action = switch-focus-between-floating-and-tiling;
    "Mod+Shift+W".action = spawn-sh "noctalia msg panel-open wallpaper";

    "Mod+T".action.spawn = "${getExe pkgs.${variables.terminal}}";
    "Mod+Tab".action = focus-window-previous;
    "Mod+U".action = focus-workspace-up;
    "Mod+Up".action = focus-window-up;
    # "Mod+V".action = spawn-sh "cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy";
    "Mod+V".action.spawn-sh = "vicinae vicinae://launch/clipboard/history";
    "Mod+W".action = toggle-window-floating;

    "Shift+XF86AudioLowerVolume" = {
      action = spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 0.1-";
      allow-when-locked = true;
    };
    "Shift+XF86AudioMute" = {
      action = spawn-sh "playerctl play-pause";
      allow-when-locked = true;
    };
    "Shift+XF86AudioRaiseVolume" = {
      action = spawn-sh "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SOURCE@ 0.1+";
      allow-when-locked = true;
    };

    "Super+Alt+S" = {
      action = spawn-sh "wl-ocr";
      allow-when-locked = true;
      hotkey-overlay.hidden = true;
    };

    "XF86AudioLowerVolume" = {
      action = spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
      allow-when-locked = true;
    };
    "XF86AudioMicMute" = {
      action = spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
      allow-when-locked = true;
    };
    "XF86AudioMute" = {
      action = spawn-sh "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      allow-when-locked = true;
    };
    "XF86AudioRaiseVolume" = {
      action = spawn-sh "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 0.1+";
      allow-when-locked = true;
    };

    "XF86Favorites".action = spawn-sh "";

    "XF86MonBrightnessDown" = {
      action = spawn "brightnessctl" "--class=backlight" "set" "5%-";
      allow-when-locked = true;
    };
    "XF86MonBrightnessUp" = {
      action = spawn "brightnessctl" "--class=backlight" "set" "+5%";
      allow-when-locked = true;
    };

    "XF86SelectiveScreenshot".action = spawn-sh "niri msg action screenshot";

    # "Mod+Escape".action = toggle-keyboard-shortcuts-inhibit;

    # "Mod+WheelScrollDown" = {
    #   action = focus-workspace-down;
    #   cooldown-ms = 150;
    # };
    # "Mod+WheelScrollUp" = {
    #   action = focus-workspace-up;
    #   cooldown-ms = 150;
    # };
    # "Mod+Ctrl+WheelScrollDown" = {
    #   action = move-column-to-workspace-down;
    #   cooldown-ms = 150;
    # };
    # "Mod+Ctrl+WheelScrollUp" = {
    #   action = move-column-to-workspace-up;
    #   cooldown-ms = 150;
    # };
    #
    # "Mod+WheelScrollRight".action = focus-column-right;
    # "Mod+WheelScrollLeft".action = focus-column-left;
    # "Mod+Ctrl+WheelScrollRight".action = move-column-right;
    # "Mod+Ctrl+WheelScrollLeft".action = move-column-left;
    #
    # "Mod+Shift+WheelScrollDown".action = focus-column-right;
    # "Mod+Shift+WheelScrollUp".action = focus-column-left;
    # "Mod+Ctrl+Shift+WheelScrollDown".action = move-column-right;
    # "Mod+Ctrl+Shift+WheelScrollUp".action = move-column-left;
  };
}
