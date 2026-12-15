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
						cargoHash = "sha256-pen4A1Q/kuTZp4odpakOtqIzOmL5R4XDatQqtW0swNc=";
					});
		};
}
