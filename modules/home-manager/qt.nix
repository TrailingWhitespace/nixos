{
  lib,
  pkgs,
  config,
  ...
}: {
  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style = {
      name = "kvantum";
      # package = pkgs.layan-gtk-theme;
    };
  };
}
