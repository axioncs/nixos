{
  description = "A Nix-flake-based Jupyter development environment";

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
            [ pkgs.python3 pkgs.uv pkgs.alejandra ]
            ++ (with pkgs.python3Packages; [ venvShellHook pip ipykernel jupyterlab ]);
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
