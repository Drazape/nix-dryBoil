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

	meta = {
		description = "In-place text expasnions for Fish";
		homepage = "https://github.com/nickeb96/puffer-fish";
		license = lib.licenses.mit;
	};
}
