# modules/programs/spicetify/spicetify.nix
{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    inputs.spicetify-nix.homeManagerModules.default
  ];

  programs.spicetify =
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      enable = true;

      enabledExtensions = with spicePkgs.extensions; [
        hidePodcasts
        autoVolume
      ];

      enabledCustomApps = with spicePkgs.apps; [
        newReleases
      ];

      enabledSnippets = with spicePkgs.snippets; [
        pointer
        removeTheArtistsAndCreditsSectionsFromTheSidebar
        hideMiniPlayerButton
        hideWhatsNewButton
        hideFriendActivityButton
      ];

      theme = {
        name = "Liquify";

        src = pkgs.fetchFromGitHub {
          owner = "NMWplays";
          repo = "Liquify";
          rev = "77a49fe4c4878a43dc2f5d58150c3055711dba9d";
          hash = "sha256-G4Gl1BWWcl0T0EXdHZ5ke+j8OCdgCopS1uh+umVIE4o=";
        };
      };

      colorScheme = "Base";
    };
}
