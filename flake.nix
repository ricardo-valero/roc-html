{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    roc.url = "github:roc-lang/roc";
  };
  # nixConfig = {
  #   extra-trusted-public-keys = "roc-lang.cachix.org-1:6lZeqLP9SadjmUbskJAvcdGR2T5ViR57pDVkxJQb8R4=";
  #   extra-trusted-substituters = "https://roc-lang.cachix.org";
  # };
  outputs =
    {
      nixpkgs,
      roc,
      ...
    }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
    in
    {
      formatter = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.nixfmt-rfc-style
      );
      devShells = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          rocPkgs = roc.packages.${system};
        in
        {
          default = pkgs.mkShell {
            name = "roc-html";
            buildInputs = builtins.attrValues {
              inherit (pkgs) nixd nil nixfmt-rfc-style;
              inherit (pkgs)
                actionlint
                check-jsonschema
                fd
                just
                pre-commit
                ratchet
                ;
              inherit (pkgs.nodePackages) prettier;
              inherit (pkgs.python312Packages) pre-commit-hooks;
              inherit (rocPkgs) full;
            };
            shellHook = "pre-commit install --overwrite";
          };
        }
      );
    };
}
