{ pkgs, ... }:

# GTK apps on Wayland (Emacs included) draw their own pointer and ignore River's
# cursor, so give them the same theme. Each host sets home.pointerCursor.size to
# match CURSOR_SIZE in config/river. Not imported by Hephaestus, where Plasma
# manages the GTK settings.
{
  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    gtk.enable = true;
  };
  gtk.enable = true;
}
