{
  description = "A Nix-flake-based Hadoop/Kafka/Spark development environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            hadoop
            apacheKafka
            spark
            duckdb
            postgresql
            protobuf
            alejandra
            (python3.withPackages (ps: with ps; [ pandas protobuf ]))
          ];
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
