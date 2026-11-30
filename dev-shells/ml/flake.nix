{
  description = "A Nix-flake-based Machine learning and bioinformatics environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = [
            (pkgs.python3.withPackages (ps: with ps; [
              numpy
              pandas
              scipy
              matplotlib
              seaborn
              scikit-learn
              biopython
              torch
              ipykernel
            ]))
            pkgs.alejandra
          ];
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
