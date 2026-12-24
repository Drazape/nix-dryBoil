# Prebuilt Linux release tarball.
# The flake input is the x86_64 portable build because the GTK/Rust app is architecture-specific and built upstream.
{
	inputs,
	pkgs,
	lib,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "pullyard";
	src = inputs.pullyard;

	nativeBuildInputs = with pkgs; [
		wrapGAppsHook4
		autoPatchelfHook
	];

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

	meta =
		lib.fixedPoints.fix (self: {
				description = "Native GitHub pull request review client";
				longDescription = ''
          Native desktop app for reviewing GitHub pull requests, reading diffs, leaving inline comments, and merging.

          On Linux it is built with GTK 4 and libadwaita. This package uses the prebuilt Linux portable release.
        '';
				branch = "main";
				homepage = "https://github.com/pullyard/pullyard";
				donationPage = "https://checkout.dodopayments.com/buy/pdt_0NpmyolvMAwxrA4eQBgpO?quantity=1";
				downloadPage = self.homepage + "/releases";
				changelog = self.homepage + "/releases";
				license = lib.licenses.mit;
				sourceProvenance = [lib.sourceTypes.binaryNativeCode];
				mainProgram = "pullyard";
				platforms = lib.platforms.linux;
			});
}
