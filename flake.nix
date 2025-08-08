{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };
  outputs =
    { self, nixpkgs }:
    {
      packages.x86_64-linux.classisland =
        let
          pkgs = import nixpkgs { system = "x86_64-linux"; };
          classisland = pkgs.callPackage ./classisland.nix { };
        in
        classisland;
      devShells.x86_64-linux.default =
        let
          pkgs = import nixpkgs { system = "x86_64-linux"; };
        in
        pkgs.mkShell {
          packages = with pkgs; [
            nuget-to-json
            dotnetCorePackages.sdk_8_0_1xx-bin
            # nix-output-monitor
          ];
        };
      packages.x86_64-linux.default = self.packages.x86_64-linux.classisland;
    };
}
