{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = inputs@{ self, nixpkgs, ... }: let
    system = "aarch64-darwin";
    pkgs = import nixpkgs { inherit system; };
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        haskell.compiler.ghc984
        haskell.packages.ghc984.cabal-install
        haskell.packages.ghc984.haskell-language-server
      ];
    };
  };
}
