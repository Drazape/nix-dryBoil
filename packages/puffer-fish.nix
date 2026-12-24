{
	pkgs,
	lib,
	inputs,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "puffer-fish";
	src = inputs.puffer-fish;

	installPhase = ''
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "mkdir"} --parents -- $out/share/fish/
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} --archive -- ./functions/ $out/share/fish/vendor_functions.d/
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} --archive -- ./conf.d/ $out/share/fish/vendor_conf.d/
  '';

	meta =
		lib.fixedPoints.fix (self: {
				description = "In-place text expansions for Fish";
				longDescription = ''
          Fish plugin that expands text in place as you type.

          Consecutive dots after `..` expand to `../..`, `../../..`, and so on; `!!` expands to the previous command, `!$` to its last argument, and `!*` to all of its arguments.
        '';
				branch = "master";
				homepage = "https://github.com/nickeb96/puffer-fish";
				changelog = self.homepage + "/releases";
				license = lib.licenses.mit;
				sourceProvenance = [lib.sourceTypes.fromSource];
				platforms = lib.platforms.unix;
			});
}
