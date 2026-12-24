{
	pkgs,
	inputs',
	...
}:
inputs'.serein.packages.serein.override {
	rustPlatform =
		pkgs.rustPlatform
		// {
			buildRustPackage = finalAttrsFunc:
				pkgs.rustPlatform.buildRustPackage (finalAttrs:
					(finalAttrsFunc finalAttrs)
					// {
						cargoLock = null;
						cargoHash = "sha256-vtpgocFUUZe0AZ/Qga2cffe3oxSjzwCO+Rs6Gj9zS9M=";
					});
		};
}
