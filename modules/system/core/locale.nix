{
  flake.nixosModules.locale = {pkgs, ...}: {
    time.timeZone = "Europe/Moscow";
    i18n.defaultLocale = "en_US.UTF-8";
    services.xserver.xkb = {
      layout = "us";
      variant = "alt-intl";
    };
    fonts.packages = with pkgs; [
      corefonts
      iosevka
      noto-fonts
    ];
  };
}
