{
  description = "A Nix-flake-based Java development environment";

  inputs.nixpkgs.url = "nixpkgs";

  outputs = { nixpkgs, ... }:
    let
      overlay = _final: prev:
        let
          jdk = prev.jdk25;
        in
        {
          inherit jdk;
          maven = prev.maven.override { jdk_headless = jdk; };
          gradle = prev.gradle.override { java = jdk; };
          lombok = prev.lombok.override { inherit jdk; };
        };

      forAll = f:
        nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
          system: f (import nixpkgs { inherit system; overlays = [ overlay ]; })
        );
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [ gcc gradle jdk maven ncurses patchelf zlib alejandra ];

          shellHook = "export JAVA_TOOL_OPTIONS=\"-javaagent:${pkgs.lombok}/share/java/lombok.jar\${JAVA_TOOL_OPTIONS:+ $JAVA_TOOL_OPTIONS}\"";
        };
      });

      formatter = forAll (pkgs: pkgs.alejandra);
    };
}
