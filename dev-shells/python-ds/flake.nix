{
  description = "A Nix-flake-based Python data-science environment (numpy, pandas, scikit-learn, web scraping)";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      forAll = f: nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          venvDir = ".venv";
          env.UV_PYTHON_DOWNLOADS = "never";
          packages =
            (with pkgs.python3Packages; [
              venvShellHook
              pip
              ipykernel
              numpy
              pandas
              scipy
              matplotlib
              scikit-learn
              beautifulsoup4
              requests
            ])
            ++ (with pkgs; [ python3 uv basedpyright ruff alejandra ]);
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
