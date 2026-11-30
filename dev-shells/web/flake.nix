{
  description = "A Nix-flake-based Web programming and web-scraping environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            nodejs
            pnpm
            alejandra
            (python3.withPackages (ps: with ps; [ requests beautifulsoup4 ]))
          ];
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
