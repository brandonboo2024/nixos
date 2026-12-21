{ ... }:

# ThinkPad laptop. Serves a local browserbench build over nginx.
{
  imports = [
    ./hardware-configuration.nix
    ../base.nix
    ../profiles/river.nix
    ../profiles/laptop.nix
    ../modules/nginx.nix
  ];

  # services.nginx.virtualHosts."browserbench.test" = {
  #   root = "/srv/browserbench";
  #   default = true;
  #   locations."/".tryFiles = "$uri $uri/ =404";
  # };

  programs.zoom-us.enable = true;
  pservices.desktopManager.plasma6.enable = true;
  
}
