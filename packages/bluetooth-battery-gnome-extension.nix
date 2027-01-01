{
	pkgs,
	lib,
	inputs,
	...
}: let
	src = inputs.gnome-bluetooth-battery-indicator;
	metadata = lib.importJSON "${src}/metadata.json";
	metadata' =
		metadata
		// {
			shell-version = lib.unique (metadata.shell-version ++ [(lib.versions.major pkgs.gnome-shell.version)]);
		};
	version = "unstable-${src.shortRev}";
in
	pkgs.gnomeExtensions.bluetooth-battery.overrideAttrs (_: {
			inherit src version;
			postPatch = ''
        printf '%s\n' ${lib.escapeShellArg (builtins.toJSON metadata')} > metadata.json
      '';
		})
