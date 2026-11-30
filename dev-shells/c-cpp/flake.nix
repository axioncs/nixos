{
  description = "A Nix-flake-based C/C++ development environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            gcc_latest
            clang-tools
            cmake
            ninja
            bear
            cppcheck
            codespell
            doxygen
            gtest
            lcov
            gdb
            valgrind
            alejandra
          ];
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
