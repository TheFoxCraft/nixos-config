{ inputs, pkgs, ... }:
{
  imports = [
    inputs.trcc-linux.nixosModules.default
    inputs.silentSDDM.nixosModules.default
  ];

  environment.systemPackages =
    with pkgs;
    (
      [
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      ]

      # development
      ++ [
        git
        vscodium
        android-studio
        cloudflared

        nodejs

        mockoon
        insomnia
        pgadmin4-desktopmode
        mongodb-compass

        nixfmt
        nil
        nixd

        openssl
        android-tools
        aapt
      ]

      # communication
      ++ [
        element-desktop
        signal-desktop
        thunderbird
        vesktop
      ]

      # gaming
      ++ [
        modrinth-app
        prismlauncher
      ]

      # tools/misc
      ++ [
        btop
        vulkan-tools
        streamcontroller
        rustdesk
        kdePackages.kdeconnect-kde
        kdePackages.krdp
        sunshine
        openssh
        fastfetch
        scrcpy
        appimage-run
        filezilla
        inkscape

        grim
        slurp
        wl-clipboard
        cliphist

        pavucontrol
        playerctl

        zip
        unzip

        bitwarden-desktop
      ]

      # misc
      ++ [
        catppuccin-sddm
      ]

      # terminal fun
      ++ [
        cava
        cowsay
        figlet
        fortune
        pipes
        unimatrix
      ]

      # hyprland
      ++ [
        swaynotificationcenter

        kitty
        waybar
        hyprpaper
        rofi
        nautilus
        yazi

        qt6Packages.qt6ct
        libsForQt5.qt5ct
        kdePackages.qtstyleplugin-kvantum
      ]

      # fonts
      ++ [
        nerd-fonts.jetbrains-mono
      ]

      # office
      ++ [
        p3x-onenote
        libreoffice
        onlyoffice-desktopeditors
      ]

    );

  virtualisation.docker.enable = true;

  programs.nix-ld.enable = true;

  programs.silentSDDM = {
    enable = true;
    theme = "default";

    profileIcons = {
      tim = ../assets/profilePicture.png;
    };

    backgrounds = {
      wallpaper = ../assets/wallpaper.png;
    };

    settings = {
      General = {
        scale = 1.25;
      };

      LockScreen = {
        blur = 0;
        background = "wallpaper.png";
      };
      "LockScreen.Message" = {
        text = "tim-fischer.dev";
      };

      LoginScreen = {
        blur = 20;
        background = "wallpaper.png";
      };
    };
  };

  programs.steam.enable = true;

  programs.trcc-linux.enable = true;

  programs.zsh = {
    enable = true;
    shellAliases = {
      ns = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
      nb = "sudo nixos-rebuild boot --flake ~/nixos-config#nixos";
      nt = "sudo nixos-rebuild test --flake ~/nixos-config#nixos";
      nv = "sudo nixos-rebuild build-vm --flake ~/nixos-config#nixos";
      nvs = "nv & ./result/bin/run-nixos-vm";
      please = "sudo";
    };
  };

  programs.xwayland.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-hyprland
  ];

}
