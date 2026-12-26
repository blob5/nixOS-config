{
  description = "NixOS";

  # Substituters used by this flake's inputs. Nix asks for confirmation the
  # first time, so a fresh install does not need --option flags.
  nixConfig = {
    extra-substituters = [
      "https://cache.flox.dev"
      "https://nix-community.cachix.org"
      "https://hyprland.cachix.org"
      "https://noctalia.cachix.org"
      "https://cache.lantian.pub/lantian" # cachyos kernel
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    minegrub-world-sel-theme = {
      url = "github:Lxtharia/minegrub-world-sel-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell/cachix";
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
      # Do not override the nixpkgs input: the pinned overlay needs this
      # flake's own nixpkgs revision to hit the upstream binary cache.
    };

    pyroclear = {
      url = "github:shreyanth-sureshkrishnaa/pyroclear";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    skwd-wall = {
      url = "github:liixini/skwd-wall/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fluxer = {
      url = "github:Hy4ri/fluxer-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    amethyst-mod-manager = {
      url = "github:ChrisDKN/Amethyst-Mod-Manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    pengvin = {
      url = "git+https://oak.radicle.garden/z2K8fticzSEZb5PF9YDFk2GHY3V3b";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    pia = {
      url = "github:mrehanabbasi/pia.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zsh plugins pinned as non-flake inputs so they are recorded in flake.lock
    # with content hashes instead of being fetched impurely via builtins.fetchGit.
    zsh-colored-man-pages = {
      url = "github:ael-code/zsh-colored-man-pages/57bdda68e52a09075352b18fa3ca21abd31df4cb";
      flake = false;
    };

    pure = {
      url = "github:sindresorhus/pure/8ec575c886c8bb33a87f80b9710ee5e379a0b589";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      hostsDir = ./hosts;

      importHostSettings = hostName: import (hostsDir + "/${hostName}/settings.nix");

      # Discover hosts from ./hosts/*/settings.nix; a host can opt out of the
      # flake outputs with `enable = false` in its settings.nix.
      hosts =
        let
          hostEntries = builtins.readDir hostsDir;
          hostNames = builtins.filter (
            name:
            hostEntries.${name} == "directory"
            && builtins.pathExists (hostsDir + "/${name}/settings.nix")
            && ((importHostSettings name).enable or true)
          ) (builtins.attrNames hostEntries);
        in
        builtins.listToAttrs (
          map (name: {
            inherit name;
            value = importHostSettings name;
          }) hostNames
        );

      # Function to create a NixOS configuration for a given host
      mkNixosConfiguration =
        hostName: hostSettings:
        let
          userSettings = hostSettings.user;
        in
        nixpkgs.lib.nixosSystem {
          system = hostSettings.system;
          modules = [
            {
              nixpkgs.overlays = [
                inputs.nix-cachyos-kernel.overlays.pinned
                (_: prev: {
                  openldap = prev.openldap.overrideAttrs {
                    doCheck = !prev.stdenv.hostPlatform.isi686;
                  };
                })
              ];
            }

            ./hosts/${hostName}/configuration.nix
            inputs.minegrub-world-sel-theme.nixosModules.default
            inputs.stylix.nixosModules.stylix
            home-manager.nixosModules.home-manager
            {
              home-manager.backupFileExtension = "backup";
              home-manager.useUserPackages = true;
              home-manager.useGlobalPkgs = true;

              home-manager.users.${userSettings.username} =
                { ... }:
                {
                  imports = [ ./hosts/${hostName}/home.nix ];

                  # Set once here instead of repeating in every home.nix.
                  home.username = userSettings.username;
                  home.homeDirectory = userSettings.homeDirectory;
                };

              home-manager.sharedModules = [
                inputs.nixcord.homeModules.nixcord
                inputs.stylix.homeModules.stylix
                # Stylix overlays are incompatible with `useGlobalPkgs` and would
                # otherwise set `nixpkgs.overlays` in the Home Manager context.
                { stylix.overlays.enable = false; }
              ];

              home-manager.extraSpecialArgs = {
                inherit inputs;
                inherit hostSettings;
                inherit userSettings;
              };
            }
          ];
          specialArgs = {
            inherit inputs;
            inherit hostSettings;
            inherit userSettings;
          };
        };
    in
    {
      # Set a standard formatter
      formatter = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ] (system: nixpkgs.legacyPackages.${system}.nixfmt);

      # Generate configurations for all hosts
      nixosConfigurations = nixpkgs.lib.mapAttrs mkNixosConfiguration hosts;
    };
}
