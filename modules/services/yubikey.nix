{
  flake.modules.nixos.yubikey = { pkgs, ... }: {
    services.udev.packages = [ pkgs.libu2f-host ];
    environment.systemPackages = [ pkgs.yubikey-manager ];
  };
}
