# Prebuilt Linux release tarball.
# The flake input is the x86_64 portable build because the GTK/Rust app is architecture-specific and built upstream.
{
	inputs,
	pkgs,
	lib,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	pname = "pullyard";
	version = "2.15.0";
	src = inputs.pullyard;

	nativeBuildInputs = [pkgs.wrapGAppsHook4 pkgs.autoPatchelfHook];

	buildInputs = with pkgs; [
		cairo
		gcc-unwrapped.lib
		glib
		graphene
		gtk4
		gtksourceview5
		libadwaita
		openssl
		pango
		vte-gtk4
		webkitgtk_6_0
	];

	dontBuild = true;

	installPhase = ''
    runHook preInstall

    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "mkdir"} --parents -- "$out/bin" "$out/share"
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "install"} --mode=755 -- bin/pullyard "$out/bin/pullyard"
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} --archive -- share/. "$out/share/"

    runHook postInstall
  '';

	meta = {
		description = "Native GitHub client for reviewing pull requests with a built-in Claude Code workspace";
		homepage = "https://github.com/pullyard/pullyard";
		license = lib.licenses.mit;
		mainProgram = "pullyard";
		platforms = lib.platforms.linux;
		sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
	};
}
