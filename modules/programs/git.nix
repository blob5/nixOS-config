{ hostSettings, ... }:

{
  # Host-specific git settings
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "git@blob5.slmail.me";
        name = "blob5";
      };
    };
    signing = {
      key = "${hostSettings.gpgkey}";
      signByDefault = true;
      format = "openpgp";
    };
  };
}
