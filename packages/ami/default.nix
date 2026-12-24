# Ami is a Tauri v1 application. Tauri v1 links against WebKitGTK 4.0, which
# Nixpkgs has removed in favour of WebKitGTK 4.1 (libsoup 3).
# The application itself only uses the Tauri builder and the generated context.
# As such, it is ported to Tauri v2 here instead of carrying a second, old nixpkgs just for WebKit.
{
	inputs,
	pkgs,
	lib,
	...
}: let
	tauriPatch = ''
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} -- ${./Cargo.toml} src-tauri/Cargo.toml
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} -- ${./Cargo.lock} src-tauri/Cargo.lock
  '';
in
	pkgs.rustPlatform.buildRustPackage (finalAttrs: {
			pname = "ami";
			version = "0.1.0";
			src = inputs.ami;

			# Read the AniList token from dconf instead of the dead OAuth cookie flow.
			patches = [./revive.patch];

			cargoRoot = "src-tauri";
			buildAndTestSubdir = "src-tauri";

			cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
				name = "${finalAttrs.pname}-${finalAttrs.version}-cargo-deps";
				inherit (finalAttrs) src;
				cargoRoot = "src-tauri";
				postPatch = tauriPatch;
				hash = "sha256-MDWeoumi72bp4+L7ITwHQIjkpzqWNpe4gDrk55dtLvU=";
			};

			npmDeps = pkgs.fetchNpmDeps {
				inherit (finalAttrs) pname version src;
				hash = "sha256-dQn4c9EppSz2UvmCTn8+EruR26zXzfB8GonSDrX7uLM=";
			};
			npmRoot = ".";

			nativeBuildInputs = with pkgs; [
				nodejs_22
				npmHooks.npmConfigHook
				pkg-config
				wrapGAppsHook3
			];

			buildInputs = with pkgs; [
				glib-networking
				gtk3
				libsoup_3
				openssl
				webkitgtk_4_1
			];

			env.NEXT_TELEMETRY_DISABLED = "1";

			postPatch =
				tauriPatch
				+ ''
          ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} -- ${./tauri.conf.json} src-tauri/tauri.conf.json
          ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} -- ${./main.rs} src-tauri/src/main.rs
        '';

			preBuild = ''
        npm run build
        npm run export
      '';

			preFixup = ''
        ${lib.getExe' pkgs.glib.dev "glib-compile-schemas"} \
        	$out/share/gsettings-schemas/$name/glib-2.0/schemas
      '';

			installPhase = ''
        runHook preInstall
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm755 target/${pkgs.stdenv.hostPlatform.rust.cargoShortTarget}/release/app $out/bin/ami
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm644 ${./ami.desktop} $out/share/applications/ami.desktop
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm644 ${./com.zigamacele.ami.gschema.xml} $out/share/gsettings-schemas/$name/glib-2.0/schemas/com.zigamacele.ami.gschema.xml
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/ami.png
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/ami.png
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/ami.png
        ${lib.getExe' pkgs.uutils-coreutils-noprefix "install"} -Dm644 src-tauri/icons/icon.png $out/share/icons/hicolor/512x512/apps/ami.png
        runHook postInstall
      '';

			meta =
				lib.fixedPoints.fix (self: {
						description = "AniList desktop client";
						longDescription = ''
              AniList desktop client built with Next.js and Tauri.

              This package ports the Rust shell from Tauri v1 to Tauri v2 for WebKitGTK 4.1 compatibility and reads the AniList access token from dconf.
            '';
						branch = "main";
						homepage = "https://github.com/zigamacele/ami";
						changelog = self.homepage + "/releases";
						sourceProvenance = [lib.sourceTypes.fromSource];
						mainProgram = "ami";
						platforms = lib.platforms.linux;
					});
		})
