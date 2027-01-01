{
	pkgs,
	lib,
	inputs,
	inputs',
}:
(
	builtins.mapAttrs
	(
		_name: value:
			lib.callPackageWith
			{inherit pkgs lib inputs inputs';}
			value {}
	)
	{
		# defined
		material-bibata-cursor = ./material-bibata-cursor;
		keyguard = ./keyguard.nix;
		chromaleon-gnome-extension = ./ChromaLeon.nix;
		gnome-bluetooth-battery-indicator = ./bluetooth-battery-gnome-extension.nix;
		gnome-improved-media-controls = ./gnome-improved-media-controls.nix;
		mosaic-wm-gnome-extension = ./mosaic-wm.nix;
		fish-hashmap = ./fish-hashmap.nix;
		puffer-fish = ./puffer-fish.nix;
		anilist-gtk = ./anilist-gtk;
		ami = ./ami;
		nvidia-470-driver = ./nvidia-470-driver.nix;
		serein = ./serein.nix;
		zapfast = ./zapfast.nix;
		nightcap-android = ./nightcap-android.nix;
		pullyard = ./pullyard.nix;
	}
)
// {
	# external
	inherit (inputs'.fish-awabbre.packages) fish-awabbre;
	inherit (inputs'.fish-nixenv.packages) fish-nixenv;
	inherit (inputs'.fish-decorate.packages) fish-decorate;
	inherit (inputs'.fish-lock-buffer.packages) fish-lock-buffer;

	nightcap-mac = inputs'.nightcap-mac.packages.default;
	paperwm = inputs'.paperwm.packages.default; # follow develop for release is incompatible
	inherit (inputs'.gotohp.packages) gotohp gotohp-cli;
	inherit (inputs'.hylki.packages) hylki;

	inherit
		(pkgs) # cache unfree
		fladder
		hplipWithPlugin
		;
}
