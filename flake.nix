{
	description = "A declarative, user friendly way of managing balatro on nix";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	};

	outputs = { ... }: {
		nixosModules.default = import ./module.nix;
		homeManagerModules.default = import ./module.nix;
	};
}
