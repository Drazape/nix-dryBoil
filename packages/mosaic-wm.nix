{
	inputs,
	pkgs,
	lib,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "mosaic-wm-gnome-extension";
	src = inputs.mosaic-wm;
	nativeBuildInputs = [pkgs.buildPackages.glib];

	buildPhase = ''
    glib-compile-schemas --strict ./extension/schemas/
  '';

	installPhase = ''
    install_path=$out/share/gnome-shell/extensions/mosaicwm@cleomenezesjr.github.io/
    ${lib.getExe' pkgs.uutils-coreutils-noprefix "mkdir"} --parents -- $install_path
    ${lib.getExe' pkgs.uutils-coreutils-noprefix "cp"} --recursive --no-target-directory -- ./extension/ $install_path
  '';

	meta =
		lib.fixedPoints.fix (self: {
				description = "Rethinking window management for GNOME Shell";
				longDescription = ''
          GNOME Shell extension that tiles windows automatically in a mosaic layout.

          It uses a radial packing algorithm, shrinks the least recently used windows into clickable live thumbnails, and overflows to another workspace when a workspace fills up.
        '';
				branch = "main";
				homepage = "https://github.com/CleoMenezesJr/MosaicWM";
				donationPage = "https://github.com/sponsors/CleoMenezesJr";
				changelog = self.homepage + "/releases";
				license = lib.licenses.gpl2Only;
				sourceProvenance = [lib.sourceTypes.fromSource];
				platforms = lib.platforms.linux;
			});
}
