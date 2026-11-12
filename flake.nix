{
  description = "NixOS";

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
      url = "github:kaylorben/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell/cachix";
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    pyroclear = {
      url = "github:shreyanth-sureshkrishnaa/pyroclear";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    skwd-wall = {
      url = "github:liixini/skwd-wall/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    psysonic = {
      url = "github:psysonic/psysonic/release";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    fluxer = {
        url = "github:Hy4ri/fluxer-flake";
        inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zsh plugins pinned as non-flake inputs so they are recorded in flake.lock
    # with content hashes instead of being fetched impurely via builtins.fetchGit.
    zsh-colored-man-pages = {
      url = "github:ael-code/zsh-colored-man-pages/57bdda68e52a09075352b18fa3ca21abd31df4cb";
      flake = false;
    };

    zsh-syntax-highlighting = {
      url = "github:zsh-users/zsh-syntax-highlighting/932e29a0c75411cb618f02995b66c0a4a25699bc";
      flake = false;
    };

    pure = {
      url = "github:sindresorhus/pure/8ec575c886c8bb33a87f80b9710ee5e379a0b589";
      flake = false;
    };
    
    amethyst-mod-manager = {
        url = "github:ChrisDKN/Amethyst-Mod-Manager";
        inputs.nixpkgs.follows = "nixpkgs";
    };
    
    lazyflakes = {
        url = "github:MaJDa-sh/lazyflakes";
        inputs.nixpkgs.follows = "nixpkgs";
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

      # Discover hosts from ./hosts/*/settings.nix and allow per-host opt-out.
      hosts =
        let
          hostEntries = builtins.readDir hostsDir;
          hostNames = builtins.filter (
            name:
            hostEntries.${name} == "directory"
            && builtins.pathExists (hostsDir + "/${name}/settings.nix")
            && name != "template"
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
                { config, ... }:
                {
                  imports = [ ./hosts/${hostName}/home.nix ];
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
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;

      # Generate configurations for all hosts
      nixosConfigurations = nixpkgs.lib.mapAttrs mkNixosConfiguration hosts;
    };
}
