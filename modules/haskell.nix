{ pkgs, ... }:

let
  ghc = pkgs.haskellPackages.ghcWithPackages (p: with p; [
    brick
    vty
    vty-crossplatform
  ]);
in
{
  environment.systemPackages = with pkgs; [
    ghc
    cabal-install
    haskell-language-server
  ];
}
