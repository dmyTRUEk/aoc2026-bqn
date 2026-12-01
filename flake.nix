{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
		bqnlsp.url = "sourcehut:~detegr/bqnlsp";
	};

	outputs = { self, nixpkgs, ... } @ inputs:
	let
		system = "x86_64-linux";
		pkgs = import nixpkgs { inherit system; };
	in {
		devShells.${system}.default = pkgs.mkShell rec {
			packages = with pkgs; [
				cbqn
				tree-sitter-grammars.tree-sitter-bqn
				inputs.bqnlsp.packages.${system}.lsp
			];
		};
	};
}
