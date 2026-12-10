# Prebuilt jpackage bundle with its own JetBrains Runtime.
# The flake input is the x86_64 release tarball, since jpackage images are architecture-specific and cannot be rebuilt from source here.
{ inputs, pkgs, lib, ... }: pkgs.stdenvNoCC.mkDerivation {
	name = "keyguard";
	version = "3.13.0";
	src = inputs.keyguard;

	nativeBuildInputs = [pkgs.autoPatchelfHook];

	buildInputs = with pkgs; [
		alsa-lib
		fontconfig
		freetype
		gcc-unwrapped.lib
		libGL
		libX11
		libXext
		libXi
		libXrender
		libXtst
		udev
		wayland
		zlib
	];

	dontBuild = true;

	installPhase = ''
		runHook preInstall

		# Keep the jpackage layout intact because the launcher resolves the application, runtime, and libapplauncher.so relative to itself.
		${lib.meta.getExe' pkgs.coreutils "mkdir"} --parents -- "$out/opt/keyguard" "$out/bin" "$out/share"
		${lib.meta.getExe' pkgs.coreutils "cp"} --archive -- bin lib "$out/opt/keyguard/"
		${lib.meta.getExe' pkgs.coreutils "cp"} --archive -- share/. "$out/share/"

		${lib.meta.getExe' pkgs.coreutils "ln"} --symbolic -- "$out/opt/keyguard/bin/Keyguard" "$out/bin/keyguard"

		# Match the launcher installed in $out/bin.
		substituteInPlace "$out/share/applications/com.artemchep.keyguard.desktop" \
			--replace-fail 'Exec=Keyguard' 'Exec=keyguard'
		substituteInPlace "$out/share/metainfo/com.artemchep.keyguard.metainfo.xml" \
			--replace-fail '<binary>Keyguard</binary>' '<binary>keyguard</binary>'

		runHook postInstall
	'';

	meta = {
		description = "Multi-client for the Bitwarden platform and KeePass (KDBX)";
		homepage = "https://github.com/AChep/keyguard-app";
		license = lib.licenses.unfreeRedistributable;
		mainProgram = "keyguard";
		platforms = lib.platforms.linux;
	};
}
