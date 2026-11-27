{
  flake.modules.nixos.netbird = { config, pkgs, ... }: {
    # Enable the NetBird client daemon and desktop GUI
    services.netbird.clients.wt0 = {
      port = 51821;
      openFirewall = true;
      openInternalFirewall = true;
      ui.enable = true;
      config = {
        ManagementURL = {
          Scheme = "https";
          Host = "957438.xyz:443"; # Replace with your domain (and :port if not 443)
        };
      };
    };

    # Required for NetBird MagicDNS to resolve internal peer hostnames properly
    services.resolved.enable = true;

    # Grant your user permission to connect/disconnect from the GUI without sudo
    users.users.user.extraGroups = [ "netbird-wt0" ];
  };
}
