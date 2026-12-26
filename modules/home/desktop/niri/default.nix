{inputs, ...}: {
  flake.homeModules.niri = {
    lib,
    pkgs,
    secrets,
    ...
  }: {
    nixpkgs.overlays = [inputs.niri.overlays.niri];
    home.packages = with pkgs; [
      nirius
    ];

    imports = [
      inputs.niri.homeModules.niri
      ./_binds.nix
    ];

    programs.niri = with lib; {
      enable = true;
      package = pkgs.stable.niri;
      settings = {
        hotkey-overlay.skip-at-startup = true;
        environment = {
          QT_QPA_PLATFORMTHEME = "qt6ct";
          _JAVA_AWT_WM_NONREPARENTING = "1";
          ELECTRON_OZONE_PLATFORM_HINT = "auto";
          QT_QPA_PLATFORM = "wayland";
          XCURSOR_SIZE = "12";
          GITHUB_TOKEN = "${secrets.github.token}";
        };

        cursor.hide-after-inactive-ms = 5000;

        xwayland-satellite = {
          enable = true;
          path = getExe pkgs.xwayland-satellite;
        };

        input = {
          focus-follows-mouse = {
            enable = true;
            max-scroll-amount = "0%";
          };
          keyboard.xkb = {
            layout = "us(altgr-intl)";
            options = "ctrl:nocaps";
          };
          touchpad = {
            dwt = true;
            click-method = "clickfinger";
            disabled-on-external-mouse = true;
            enable = true;
            natural-scroll = true;
            scroll-method = "two-finger";
            tap = true;
          };
          warp-mouse-to-focus.enable = true;
        };

        gestures = {
          dnd-edge-view-scroll = {
            trigger-width = 30;
            delay-ms = 100;
            max-speed = 1500;
          };

          dnd-edge-workspace-switch = {
            trigger-height = 50;
            delay-ms = 100;
            max-speed = 1500;
          };

          hot-corners.enable = true;
        };

        layer-rules = [
          {
            place-within-backdrop = true;
            matches = [
              {
                namespace = "^noctalia-backdrop";
              }
            ];
            excludes = [];
          }
        ];

        overview.workspace-shadow.enable = true;

        layout = {
          focus-ring = {
            active.gradient = {
              angle = 45;
              from = "#80c8ff";
              to = "#c7ff7f";
            };
            inactive.gradient = {
              angle = 45;
              from = "#505050";
              relative-to = "workspace-view";
              to = "#808080";
            };
            width = 2;
          };

          gaps = 16;

          preset-column-widths = [
            {proportion = 0.33333;}
            {proportion = 0.5;}
            {proportion = 0.66667;}
            {proportion = 1.0;}
          ];
          default-column-width = {
            proportion = 1.0;
          };
          struts = {
            left = 64;
            right = 64;
          };
        };

        outputs."eDP-1" = {
          mode = {
            height = 2160;
            width = 3840;
          };
          scale = 2.0;
          transform.rotation = 0;
        };

        prefer-no-csd = true;

        spawn-at-startup = with pkgs; [
          {sh = "wl-paste --type text --watch cliphist store";}
          {sh = "wl-paste --type image --watch cliphist store";}
          {sh = "noctalia";}
          {sh = "~/scripts/startup.sh";}
          {sh = "niriusd";}
          {sh = "${getExe nextcloud-client}";}
          {sh = "rfkill unblock bluetooth && bluetoothctl power off";}
        ];

        window-rules = [
          # float
          {
            open-floating = true;
            excludes = [];
            matches = [
              {title = "^Picture-in-Picture$";}
              {app-id = "nextcloud$";}
              {
                app-id = "^org\\.keepassxc\\.KeePassXC$";
                title = "Unlock Database - KeePassXC";
              }
              {
                app-id = "^org\\.keepassxc\\.KeePassXC$";
                title = "^KeePassXC - (.*)";
              }
            ];
          }

          {
            open-floating = true;
            matches = [
              {
                title = "fsel-launcher";
              }
              {
                title = "otter-launcher";
              }
            ];
            # default-column-width = {fixed = 500;};
            # default-window-height = {fixed = 430;};
          }

          {
            block-out-from = "screencast";
            excludes = [];
            matches = [
              {app-id = "^org\\.keepassxc\\.KeePassXC$";}
              {app-id = "ferdium$";}
              {app-id = "polkit$";}
            ];
          }

          {
            matches = [{is-window-cast-target = true;}];

            focus-ring = {
              active.color = "#f38ba8";
              inactive.color = "#7d0d2d";
            };

            border = {
              inactive.color = "#7d0d2d";
            };

            shadow = {
              color = "#7d0d2d70";
            };

            tab-indicator = {
              active.color = "#f38ba8";
              inactive.color = "#7d0d2d";
            };
          }
        ];
      };
    };
  };
}
