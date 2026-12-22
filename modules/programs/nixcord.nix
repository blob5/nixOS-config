{ ... }:

{
  programs.nixcord = {
    enable = true;

    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };

    config.plugins.sunbird = {
      call-timer.enable = true;
      fakenitro.enable = true;
      member-count.enable = true;
      message-logger = {
        enable = true;
        ignoreSelf = true;
      };
      new-guild-settings.enable = true;
      silent-message-toggle.enable = true;
      no-telemetry.enable = true;
      spotify-tweaks = {
        enable = true;
        freeListenAlong = false;
        keepActivityWhenIdle = false;
        keepPlayingInVoice = true;
      };
      relationship-notifier.enable = true;
    };
  };
}
