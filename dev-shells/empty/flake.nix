{
  description = "A Nix-flake-based Empty dev template that you can customize at will";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [ alejandra ];
          env = { };
          shellHook = "";
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
