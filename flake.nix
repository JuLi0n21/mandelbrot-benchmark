{
  description = "Dev environment for Horsa";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      pkgs = import nixpkgs { system = "x86_64-linux"; };

      bun-canary = pkgs.bun.overrideAttrs (old: {
        version = "canary";
        src = pkgs.fetchurl {
          url = "https://github.com/oven-sh/bun/releases/download/canary/bun-linux-x64.zip";
          hash = "sha256-RfXGAKwPo4RFX1Cu/aUejDYsrCKQDTlXX0YkmRL+0Lg=";
        };
      });
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = with pkgs; [
          gleam
          bun-canary
          go_1_26
        ];
      };
    };
}
