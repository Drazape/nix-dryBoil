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
		lib.fixedPoints.fix (self:
				(builtins.removeAttrs previousAttrs.meta ["maintainers" "teams"])
				// {
					longDescription = ''
            Lightweight, native Discord desktop client written in Rust using egui and wgpu.
          '';
					branch = "main";
					downloadPage = self.homepage + "/releases";
					changelog = self.homepage + "/releases";
					sourceProvenance = [lib.sourceTypes.fromSource];
				});
})
