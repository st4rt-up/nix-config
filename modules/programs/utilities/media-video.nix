{
  modules.media-video.nixos = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      mpv
      yt-dlp
    ];
  };
}
