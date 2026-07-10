{ hostSettings, ... }:

{
  # Host-specific git settings
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "blob5@noreply.codeberg.org";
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
