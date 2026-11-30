{
  description = "A Nix-flake-based SQL and database development environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            sqlite
            sqlitebrowser
            duckdb
            postgresql
            pgcli
            sqlfluff
            alejandra
          ];
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
