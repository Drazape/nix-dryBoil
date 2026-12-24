{
	inputs,
	pkgs,
	lib,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "gnome-improved-media-controls";
	src = inputs.gnome-improved-media-controls;
	nativeBuildInputs = [pkgs.buildPackages.glib];

	configurePhase = ''
    substituteInPlace ./Makefile \
    	--replace-fail '$(HOME)/.local' "$out"
  '';

	meta =
		lib.fixedPoints.fix (self: {
				description = "GNOME Shell extension that extends the native MPRIS implementation";
				longDescription = ''
          GNOME Shell extension that enhances GNOME's native media controls instead of replacing them.

          It adds a now-playing indicator in the top bar and a seek bar, shuffle, and loop controls to the native media notifications in the date menu and on the lock screen, with support for multiple players.
        '';
				branch = "main";
				homepage = "https://github.com/m-obeid/gnome-improved-media-controls";
				changelog = self.homepage + "/releases";
				license = lib.licenses.mit;
				sourceProvenance = [lib.sourceTypes.fromSource];
				platforms = lib.platforms.linux;
			});
}
