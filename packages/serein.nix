{
	pkgs,
	lib,
	inputs',
	...
}:
(inputs'.serein.packages.serein.override {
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
})
.overrideAttrs (previousAttrs: {
	meta =
		(builtins.removeAttrs previousAttrs.meta ["maintainers" "teams"])
		// {
			longDescription = ''
        Lightweight, native Discord desktop client written in Rust using egui and wgpu.
      '';
			branch = "main";
			downloadPage = "https://github.com/ViceVerse-cz/Serein/releases";
			changelog = "https://github.com/ViceVerse-cz/Serein/releases";
			sourceProvenance = [lib.sourceTypes.fromSource];
		};
})
