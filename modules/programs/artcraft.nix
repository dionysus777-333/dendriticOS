# modules/programs/artcraft.nix
{ inputs, ... }:
{
  flake-file.inputs = {
    artcraft = {
      url = "github:ipeglin/artcraft-nix";
      # Omit inputs.nixpkgs.follows so it uses the nixpkgs revision
      # verified against the AppImage runtime libraries by upstream CI.
    };
  };

  flake.modules.nixos.artcraft = {
    imports = [ inputs.artcraft.nixosModules.default ];

    programs.artcraft = {
      enable = true;

      # Optional: install only specific apps or pin a version with underscores.
      # Omit this line to install all apps at their latest verified release.
      # apps = [ "photocraft" "vectorcraft_0_4_0" ];

      # Optional: set to false only if you manage /usr/share/fonts yourself.
      # linkFonts = false;
    };
  };
}
