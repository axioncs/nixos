{
  description = "A Nix-flake-based Rust development environment";

  inputs = {
    nixpkgs.url = "nixpkgs";
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, fenix, ... }:
    let
      forAll = f:
        nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
          system: f system nixpkgs.legacyPackages.${system}
        );
    in
    {
      devShells = forAll (system: pkgs:
        let
          toolchain = fenix.packages.${system}.combine (
            with fenix.packages.${system}.stable; [ cargo clippy rustc rustfmt rust-src ]
          );
        in
        {
          default = pkgs.mkShell {
            packages =
              [ toolchain fenix.packages.${system}.rust-analyzer ]
              ++ (with pkgs; [ openssl pkg-config cargo-deny cargo-edit cargo-watch alejandra ]);

            env.RUST_SRC_PATH = "${toolchain}/lib/rustlib/src/rust/library";
          };
        });

      formatter = forAll (_: pkgs: pkgs.alejandra);
    };
}
