{
  description = "A Nix-flake-based R development environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default =
          let
            rEnv = pkgs.rWrapper.override {
              packages = with pkgs.rPackages; [ knitr rmarkdown languageserver ];
            };
          in
          pkgs.mkShellNoCC {
            packages = [
              rEnv
              pkgs.pandoc
              (pkgs.texlive.withPackages (ps: [ ps.scheme-medium ]))
              pkgs.alejandra
            ];
          };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
