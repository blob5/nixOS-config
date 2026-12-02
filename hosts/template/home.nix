{ ... }:

{
  imports = [
    # Base user environment (shell, git, ssh, CLI tools)
    ../common/home/base.nix

    # Graphical hosts also want the desktop applications:
    ../common/home/desktop.nix

    # Compositor configuration (matches `compositor` in settings.nix)
    ../../modules/desktop/compositors/default.nix
  ];
}
