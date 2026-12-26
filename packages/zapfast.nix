{
	pkgs,
	inputs',
	...
}: let
	cargoHash = "sha256-cz23xfBrCbCLFwALgBrjYSkFqhvr0BgRn9yyfEcxkLQ=";
in
	inputs'.zapfast.packages.zapfast.overrideAttrs (previousAttrs: {
		inherit cargoHash;
		# Upstream imports ./Cargo.lock through importCargoLock, which makes every evaluator fetch its git dependencies.
		# Fetch the same dependencies from one fixed-output hash instead; the cache workflow refreshes it.
		cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
			inherit (previousAttrs) pname version src;
			hash = cargoHash;
		};
	})
