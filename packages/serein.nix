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
							cargoHash = "sha256-VafsOKXu64DmBgwbpVlzytD5gUk748xSqDNZ7DGiwNs=";
						});
		};
}
