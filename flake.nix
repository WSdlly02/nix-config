{
  description = "WSdlly02's NixOS flake";
  inputs = {
    # Private inputs
    atrust-rs = {
      url = "git+ssh://git@github.com/WSdlly02/atrust-rs.git";
      flake = false;
    };
    deterministic-constrained-generator = {
      url = "git+ssh://git@github.com/WSdlly02/deterministic-constrained-generator.git";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    prismagent = {
      url = "git+ssh://git@github.com/WSdlly02/PrismAgent.git";
      flake = false;
    };

    agenix = {
      url = "github:ryantm/agenix/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    codex-desktop-linux = {
      url = "github:ilysenko/codex-desktop-linux/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    ecoflow-rs = {
      url = "github:WSdlly02/ecoflow-rs/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    my-codes = {
      url = "github:WSdlly02/my-codes/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz";
    quadlet-nix.url = "github:SEIAROTg/quadlet-nix";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/main";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    inputs:
    let
      inherit (inputs.nixpkgs-unstable) lib;
      inherit (inputs.self.lib) pkgs';
      exposedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      # this function folds over all exposed systems and merges the results
      forExposedSystems = f: lib.foldl' lib.recursiveUpdate { } (map f exposedSystems);
    in
    {
      lib = import ./lib { inherit lib inputs; };

      homeConfigurations = {
        "wsdlly02@WSdlly02-PC" = import ./hosts/WSdlly02-PC/home.nix { inherit inputs pkgs'; };
        "wsdlly02@WSdlly02-WSL" = import ./hosts/WSdlly02-WSL/home.nix { inherit inputs pkgs'; };
        "wsdlly02@WSdlly02-SRV-JP" = import ./hosts/WSdlly02-SRV-JP/home.nix { inherit inputs pkgs'; };
        "wsdlly02@WSdlly02-RPi5" = import ./hosts/WSdlly02-RPi5/home.nix { inherit inputs pkgs'; };
      };
      nixosConfigurations = {
        "WSdlly02-PC" = import ./hosts/WSdlly02-PC/nixos.nix { inherit inputs pkgs'; };
        "WSdlly02-RPi5" = import ./hosts/WSdlly02-RPi5/nixos.nix { inherit inputs pkgs'; };
        "WSdlly02-SRV-JP" = import ./hosts/WSdlly02-SRV-JP/nixos.nix { inherit inputs pkgs'; };
        "WSdlly02-WSL" = import ./hosts/WSdlly02-WSL/nixos.nix { inherit inputs pkgs'; };
      };
      overlays.default =
        final: _prev:
        import ./pkgs {
          pkgs = final;
          inherit inputs;
        };
    }
    // forExposedSystems (
      system:
      let
        pkgs = pkgs' { inherit system; };
        exposedPackages = import ./pkgs { inherit inputs pkgs; };
      in
      {
        devShells."${system}" = { };
        formatter."${system}" = pkgs.nixfmt-tree;
        legacyPackages."${system}" =
          exposedPackages
          // inputs.my-codes.legacyPackages."${system}"
          // {
            nixpkgs-unstable = pkgs;
          };
        packages."${system}" = {
          codex-latest = pkgs.callPackage ./lib/codex-latest.nix { inherit lib inputs; };
        };
      }
    );
}
