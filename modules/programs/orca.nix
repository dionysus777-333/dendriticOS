# modules/programs/orca.nix
{ inputs, ... }:
{
  flake-file.inputs = {
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
      # Omit inputs.nixpkgs.follows so Nix can hit cache.numtide.com binaries
    };
  };

  flake.modules.nixos.orca = { pkgs, ... }: {
    nix.settings = {
      extra-substituters = [ "https://cache.numtide.com" ];
      extra-trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      ];
    };

    environment.systemPackages = [
      inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.orca
    ];
  };
}
