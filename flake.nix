{
  description = "Lean 4 (v4.23.0) development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/04f5c2ab7ab7de963bc272b161eb5df8a352b068";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: {
        lean4 = pkgs.lean4;
        default = pkgs.lean4;
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          # lean4 パッケージには lean と lake の両方が含まれる
          packages = [ pkgs.lean4 ];
        };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt-rfc-style);
    };
}
