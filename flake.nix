{
  description = "sindrenm NixOS system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin-palette = {
      url = "github:catppuccin/palette";
      flake = false;
    };

    claude-desktop = {
      url = "github:aaddrick/claude-desktop-debian";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    figx-src = {
      url = "github:sindrenm/figx";
      flake = false;
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hunk = {
      url = "github:modem-dev/hunk";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-nightly-overlay = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixCats.url = "github:BirdeeHub/nixCats-nvim";

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim-smart-splits-backend-kitty-src = {
      url = "github:smart-splits-nvim/backend-kitty";
      flake = false;
    };

    nvim-touchup-src = {
      url = "github:noisesfromspace/touchup.nvim";
      flake = false;
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    openlogi = {
      url = "github:AprilNEA/OpenLogi?dir=packaging";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      catppuccin,
      catppuccin-palette,
      claude-desktop,
      figx-src,
      home-manager,
      hunk,
      mangowm,
      neovim-nightly-overlay,
      nixCats,
      nixos-hardware,
      nixpkgs,
      noctalia,
      nvim-smart-splits-backend-kitty-src,
      nvim-touchup-src,
      openlogi,
      zen-browser,
      ...
    }:
    let
      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          specialArgs = { inherit hostname nixos-hardware; };

          modules = [
            ./hosts/${hostname}/configuration.nix

            {
              nixpkgs.overlays = [
                claude-desktop.overlays.default
                neovim-nightly-overlay.overlays.default

                (import ./overlays/android-studio-canary.nix)
                (import ./overlays/build-brief.nix)
                (import ./overlays/figx.nix { src = figx-src; })
                (import ./overlays/kotlin-lsp.nix)
                (import ./overlays/openlogi.nix { flake = openlogi; })
              ];
            }

            mangowm.nixosModules.mango

            home-manager.nixosModules.home-manager

            openlogi.nixosModules.default

            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = {
                inherit catppuccin catppuccin-palette;
                inherit hunk;
                inherit mangowm;
                inherit nixCats;
                inherit noctalia;
                inherit nvim-smart-splits-backend-kitty-src nvim-touchup-src;
                inherit zen-browser;
              };
            }
          ];
        };
    in
    {
      # Packages maintained in this repo, exposed so nix-update can bump them.
      packages.x86_64-linux =
        let
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            overlays = [ (import ./overlays/build-brief.nix) ];
          };
        in
        {
          inherit (pkgs) build-brief;
        };

      nixosConfigurations = {
        sindrenm-framework = mkHost "sindrenm-framework";
        sindrenm-home-nixos = mkHost "sindrenm-home-nixos";
        sindrenm-work-nixos = mkHost "sindrenm-work-nixos";
      };
    };
}
