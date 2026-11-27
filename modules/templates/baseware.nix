{ inputs, ... }:
{
  flake.modules.nixos.baseware = { pkgs, ... }: {
    imports = with inputs.self.modules.nixos; [
      flatpak
      whatisit
      netbird
    ];
    environment.systemPackages = with pkgs; [
      parted
      alsa-utils
      keyutils
      qimgv
      evtest
      lact
      yazi
      cifs-utils
      samba
      nemo
      kdePackages.kio
      kdePackages.kio-extras
      kdePackages.kio-fuse
      kdePackages.kleopatra
      kdePackages.okular
      zotero
      localsend
      qdirstat
      piper
      libratbag
      ungoogled-chromium
      qbittorrent-enhanced
      persepolis
      vlc
      libreoffice
      moonlight-qt
      distrobox
      gajim
      audacity
      graphviz
      smartmontools
      peazip
      mousepad
      session-desktop
      signal-desktop
      oniux
      yubikey-manager
      yubikey-personalization
      firefox
      bitwarden-desktop
    ];
    services.flatpak.packages = [
      "com.github.vikdevelop.photopea_app"
      "com.logseq.Logseq"
      "org.openshot.OpenShot"
    ];

    security.pam.services.greetd.kwallet.enable = false;
    security.pam.services.login.kwallet.enable = false;
    security.pam.services.sddm.kwallet.enable = false;
    
    services.gvfs.enable = true;
    programs.appimage = {
      enable = true;
      binfmt = true; # Allows you to run AppImages directly with ./file.AppImage
    };
    virtualisation.podman = {
      enable = true;
      dockerCompat = true;  # Creates a 'docker' alias for podman compatibility
      defaultNetwork.settings.dns_enabled = true;
    };
    services.ratbagd.enable = true;
    services.mullvad-vpn = {
      enable = true; 
      gui.enable = true;
    };
    programs.gnupg.agent.enable = true;
    xdg.mime.defaultApplications = {
      "application/pdf" = "org.pwmt.zathura.desktop";
    };
  };
  flake.modules.homeManager.baseware = {
    imports = with inputs.self.modules.homeManager; [
      demacsu
      keepassxc 
      nixvim
      librewolf
      syncthing
    ];
  };
}

