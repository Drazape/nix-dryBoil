# Prebuilt jpackage bundle with its own JetBrains Runtime.
# The flake input is the x86_64 release tarball, since jpackage images are architecture-specific and cannot be rebuilt from source here.
{
	inputs,
	pkgs,
	lib,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "keyguard";
	version = "3.13.0";
	src = inputs.keyguard;

	nativeBuildInputs = [pkgs.autoPatchelfHook pkgs.makeWrapper];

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
		libxcursor
		udev
		wayland
		zlib
	];

	dontBuild = true;

	installPhase = ''
    runHook preInstall

    # Keep the jpackage layout intact because the launcher resolves the application, runtime, and libapplauncher.so relative to itself.
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "mkdir"} --parents -- "$out/opt/keyguard" "$out/bin" "$out/share"
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} --archive -- bin lib "$out/opt/keyguard/"
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} --archive -- share/. "$out/share/"

    # libX11 dlopen()s libXcursor.so.1 when AWT creates a cursor. Its
    # runpath cannot contain libXcursor without a dependency cycle, so
    # expose it through LD_LIBRARY_PATH or the app falls back to the
    # unthemed core X cursor font.
    makeWrapper "$out/opt/keyguard/bin/Keyguard" "$out/bin/keyguard" \
    	--suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [pkgs.libxcursor]}

    # Match the launcher installed in $out/bin.
    substituteInPlace "$out/share/applications/com.artemchep.keyguard.desktop" \
    	--replace-fail 'Exec=Keyguard' 'Exec=keyguard'
    substituteInPlace "$out/share/metainfo/com.artemchep.keyguard.metainfo.xml" \
    	--replace-fail '<binary>Keyguard</binary>' '<binary>keyguard</binary>'

    runHook postInstall
  '';

	meta =
		lib.fixedPoints.fix (self: {
				description = "Multi-client for the Bitwarden platform and KeePass (KDBX)";
				longDescription = ''
          Third-party multi-client for the Bitwarden platform and KeePass (KDBX) files, with offline access, passkeys, and a watchtower for finding weak or reused passwords.

          This package uses the prebuilt Linux jpackage bundle, which includes its own JetBrains Runtime.
        '';
				branch = "master";
				homepage = "https://github.com/AChep/keyguard-app";
				downloadPage = self.homepage + "/releases";
				changelog = self.homepage + "/releases";
				license = lib.licenses.unfreeRedistributable;
				sourceProvenance = [lib.sourceTypes.binaryNativeCode lib.sourceTypes.binaryBytecode];
				mainProgram = "keyguard";
				platforms = lib.platforms.linux;
			});
}
