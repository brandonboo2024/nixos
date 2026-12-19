{ ... }:

# ThinkPad laptop. Shared settings come from home/base.nix; only
# Daedalus-specific ones go here, e.g.
#   xdg.configFile."foo" = linkDotfile "foo";
{
  imports = [
    ./base.nix
    ./profiles/river.nix
    ./modules/cursor.nix
  ];

  # Keep in step with CURSOR_SIZE in config/river/environment.
  home.pointerCursor.size = 36;

  gtk.font = {
    name = "Noto Sans";
    size = 10;
  };
}
