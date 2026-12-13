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
							cargoHash = "sha256-DJgfO5L0exu9V7Xwi5i7KHbN7zhSHoR4Frv7GhY4LX4=";
						});
		};
}
