{
	inputs,
	pkgs,
	lib,
	formats ? ["standard"],
	variants ? [
		"Apricot"
		"Beige"
		"Blush"
		"Brown"
		"Charcoal"
		"Cloud"
		"Deep-Blue"
		"Grey"
		"Ice-Blue"
		"Lilac"
		"Lime"
		"Midnight"
		"Mint"
		"Moss"
		"Noir"
		"Peach"
		"Pink-Pastel"
		"Pink-Rose"
		"Sage"
		"Salmon"
		"Sand"
		"Seafoam"
		"Sky-Blue"
		"Slate"
		"Soft-Blue"
		"Sunset"
		"Teal"
		"Violet"
	],
	theme ? "Light",
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "material-bibata-cursor";
	src = inputs.${"material-bibata-cursor-" + theme};

	configurePhase =
		builtins.concatStringsSep "\n"
		<| lib.attrsets.mapAttrsToList
		(formatName: fileNames: ''
        if ${
					if builtins.elem formatName formats
					then "false"
					else "true"
				}
        then ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "rm"} --recursive --force -- ./Bibata-Material-*-${theme}/{${builtins.concatStringsSep "," fileNames}}
        fi
      '')
		{
			standard = ["cursors" "index.theme"];
			hypr = ["hyprcursors" "manifest.hl"];
		};

	installPhase = ''
    install_path=$out/share/icons/
    ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "mkdir"} --parents -- $install_path
    for variant in ${builtins.concatStringsSep " " variants}
    	do ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "cp"} --recursive -- ./Bibata-Material-$variant-${theme}/ $install_path
    done
  '';

	meta = {
		description = "28 Bibata cursor themes, colored using Material Design 3's tonal system";
		longDescription = ''
      Collection of Bibata cursor themes for the selected theme variant, colored using Material Design 3's tonal system.

      The package uses the prebuilt release assets and installs the standard Xcursor themes, optionally including Hyprcursor support.
    '';
		branch = "master";
		homepage = "https://github.com/SakibShahariar/material-bibata-cursor";
		downloadPage = "https://github.com/SakibShahariar/material-bibata-cursor/releases";
		changelog = "https://github.com/SakibShahariar/material-bibata-cursor/releases";
		sourceProvenance = [lib.sourceTypes.binaryBytecode];
		platforms = lib.platforms.linux;

		# though the upstream repository is MIT licensed,
		# this package uses the pre-built release assets, which are GPL3+ licensed.
		#
		# REF:
		# - https://github.com/SakibShahariar/material-bibata-cursor#license-and-attribution
		# - https://github.com/Drazape/nix-dryBoil/issues/18
		license = lib.licenses.gpl3Plus;
	};
}
