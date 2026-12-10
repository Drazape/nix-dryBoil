{ pkgs, inputs', ... }: inputs'.serein.packages.serein.override {
	rustPlatform = pkgs.rustPlatform // {
		buildRustPackage = finalAttrsFunc:
			pkgs.rustPlatform.buildRustPackage (finalAttrs: (finalAttrsFunc finalAttrs) // {
				cargoLock = null;
				cargoHash = "sha256-sF4OXsy4ynzrw3SzcJQDWq+SPU2HoMc2RvsTWHc3Sjg=";
		});
	};
}
