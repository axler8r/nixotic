{ lib, ... }:

let
  # Fixed so dconf can point the default profile at the Solarized Light palette
  profileUuid = "d60ce28a-ba3d-446b-b35b-92bf4144b81c";

  # Same ANSI mapping as home/kitty.nix (docs/colour-token-taxonomy.md)
  colours = {
    Foreground = "#839496"; # base0
    Background = "#fdf6e3"; # base3
    CursorBackground = "#d33682"; # magenta
    CursorForeground = "#fdf6e3"; # base3
    TitlebarForeground = "#657b83"; # base00
    TitlebarBackground = "#fdf6e3"; # base3

    Color0 = "#073642"; # base02
    Color1 = "#dc322f"; # red
    Color2 = "#859900"; # green
    Color3 = "#b58900"; # yellow
    Color4 = "#268bd2"; # blue
    Color5 = "#d33682"; # magenta
    Color6 = "#2aa198"; # cyan
    Color7 = "#eee8d5"; # base2
    Color8 = "#002b36"; # base03
    Color9 = "#cb4b16"; # orange
    Color10 = "#93a1a1"; # base1
    Color11 = "#839496"; # base0
    Color12 = "#657b83"; # base00
    Color13 = "#6c71c4"; # violet
    Color14 = "#586e75"; # base01
    Color15 = "#fdf6e3"; # base3

    BellForeground = "#fdf6e3";
    BellBackground = "#cb4b16"; # orange
    RemoteForeground = "#fdf6e3";
    RemoteBackground = "#6c71c4"; # violet
    SuperuserForeground = "#fdf6e3";
    SuperuserBackground = "#dc322f"; # red
  };
in
{
  programs.ptyxis.enable = true;

  # programs.ptyxis.palettes writes to $XDG_CONFIG_HOME/org.gnome.Prompt, which
  # this Ptyxis does not read; user palettes live in $XDG_DATA_HOME.
  # Solarized Light is the only scheme, so both interface styles use it.
  xdg.dataFile."org.gnome.Ptyxis/palettes/solarized-light.palette".text = lib.generators.toINI { } {
    Palette.Name = "Solarized Light";
    Light = colours;
    Dark = colours;
  };

  dconf.settings = {
    "org/gnome/Ptyxis" = {
      interface-style = "light";
      default-profile-uuid = profileUuid;
      profile-uuids = [ profileUuid ];
    };
    "org/gnome/Ptyxis/Profiles/${profileUuid}" = {
      label = "Solarized Light";
      palette = "solarized-light";
    };
  };
}
