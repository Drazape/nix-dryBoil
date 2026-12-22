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
						cargoHash = "sha256-NhpkvLj/ny9mLdrL6ec5pWNrGsEgG5G6ktJ6PauGEBs=";
					});
		};
}
