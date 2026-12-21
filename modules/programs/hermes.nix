# modules/programs/hermes.nix
{ inputs, ... }:
{
  flake.modules.nixos.hermes = { pkgs, ... }: {
    environment.systemPackages = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
      hermes-desktop
      # hermes-agent # Optional: also expose the CLI on your PATH
    ];
  };
}
