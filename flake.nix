{
  description = "Flake for the SuperShopInvoicer Website";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.mkShell {
        buildInputs = with pkgs; [
          http-server
          prettier
        ];
      };
    }) inputs.nixpkgs.legacyPackages;
  };
}
