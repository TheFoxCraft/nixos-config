{
  # Desktop
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.printing.enable = true;

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.openssh.enable = true;

  # Cloudflare
  services.cloudflared = {
    enable = true;
    tunnels = {
      "d1fe2afc-f1e0-47ef-9a2f-6f2670aee425" = {
        credentialsFile = "/home/tim/.cloudflared/d1fe2afc-f1e0-47ef-9a2f-6f2670aee425.json";
        default = "http_status:404";
      };
    };
  };
}
