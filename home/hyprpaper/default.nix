{
  home.file.".wallpaper".source = ../../assets/wallpaper.png;
  
  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [
        "~/.wallpaper"
      ];

      wallpaper = [
        {
          monitor = "";
          path = "~/.wallpaper";
        }
      ];

      splash = false;
    };
  };
}
