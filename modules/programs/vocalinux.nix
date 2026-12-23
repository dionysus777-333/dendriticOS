# modules/programs/vocalinux.nix
{ inputs, ... }:
{
  flake-file.inputs = {
    vocalinux = {
      url = "github:VocaHQ/vocalinux";
      # Omit inputs.nixpkgs.follows so pywhispercpp builds against
      # the upstream flake's pinned nixos-unstable revision.
    };
  };

  flake.modules.nixos.vocalinux = {
    imports = [ inputs.vocalinux.nixosModules.vocalinux ];

    programs.vocalinux.enable = true;

    # Required on Wayland for global push-to-talk hotkeys (/dev/input)
    # and ydotool/evdev text injection (/dev/uinput).
    users.users.user.extraGroups = [
      "input"
      "uinput"
    ];
  };
}
