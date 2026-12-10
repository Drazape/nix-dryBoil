{
	description = "dryBoil mono-repo with practical packages and modules";

	inputs = {
		flake-parts = { type="github"; owner="hercules-ci"; repo="flake-parts"; };
		nixpkgs = { type="github"; owner="NixOS"; repo="nixpkgs"; ref="nixpkgs-unstable"; };


		nvidia-470xx = { # Kepler (470) kernel-compatibility patches
			type = "github"; owner="haxllo"; repo="nvidia-470xx-linux-7.0";
			flake = false;
		};
		nvidia-470xx-upstream-patches = {
			type="github"; owner="joanbm"; repo="nvidia-470xx-linux-mainline";
			flake = false;
		};

		paperwm = {
			type="github"; owner="paperwm"; repo="PaperWM";
			ref = "develop"; # release is broken
		};

		chromaleon = {
			url = "https://github.com/Fabito02/ChromaLeon/releases/latest/download/user-accent-colors@fabito02.shell-extension.zip";
			flake = false;
		};
		chromaleon-preload = {
			type = "github"; owner="Fabito02"; repo="chromaleon-preload";
			flake = false;
		};

		gnome-improved-media-controls = {
			type="github"; owner="m-obeid"; repo="gnome-improved-media-controls";
			flake = false;
		};
		gotohp = {
			type="github"; owner="xob0t"; repo="gotohp";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		mosaic-wm = {
			type="github"; owner="CleoMenezesJr"; repo="MosaicWM";
			flake = false;
		};

		material-bibata-cursor-Light = {
			url = "https://github.com/SakibShahariar/material-bibata-cursor/releases/download/v1.6.0/bibata-material-light-v1.6.0.tar.gz";
			flake = false;
		};
		material-bibata-cursor-Dark = {
			url = "https://github.com/SakibShahariar/material-bibata-cursor/releases/download/v1.6.0/bibata-material-dark-v1.6.0.tar.gz";
			flake = false;
		};

		keyguard = {
			url = "https://github.com/AChep/keyguard-app/releases/download/r20261208/Keyguard-3.13.0-linux-x86_64.tar.gz";
			flake = false;
		};
		serein = {
			type="github"; owner="ViceVerse-cz"; repo="Serein";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};

		fish-hashmap = {
			type="github"; owner="JoelTowell"; repo="hashmap.fish";
			flake = false;
		};

		anilist-gtk = {
			type="github"; owner="lunananananananana"; repo="AniList-GTK";
			flake = false;
		};
		ami = {
			type="github"; owner="zigamacele"; repo="ami";
			flake = false;
		};

		fish-awabbre = {
			type="github"; owner="Drazape"; repo="fish-awabbre";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
				fish-helpText.follows = "fish-helpText";
				fish-format.follows = "fish-format";
			};
		};
		fish-nixenv = {
			type="github"; owner="Drazape"; repo="fish-nixenv";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		fish-helpText = {
			type="github"; owner="Drazape"; repo="fish-helpText";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		fish-format = {
			type="github"; owner="Drazape"; repo="fish-format";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		fish-lock-buffer = {
			type="github"; owner="Drazape"; repo="fish-lock-buffer";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};

		nightcap-android = {
			type="github"; owner="CoderDayton"; repo="nightcap";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		nightcap-mac = {
			type="github"; owner="CoderDayton"; repo="nightcap-mac";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = inputs@{ flake-parts, ... }:
		flake-parts.lib.mkFlake { inherit inputs; } {
			systems = ["x86_64-linux"];
			perSystem = { system, inputs', pkgs, lib, ... }: {
				_module.args.pkgs = import inputs.nixpkgs {
					inherit system;
					config = {
						allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["nvidia-x11" "keyguard"];
						nvidia.acceptLicense = true;
					};
				};

				packages =
					# defined
					(builtins.mapAttrs (name: value: lib.callPackageWith { inherit pkgs lib inputs; } value {}) {
						material-bibata-cursor = ./packages/material-bibata-cursor;
						keyguard = ./packages/keyguard.nix;
						chromaleon-gnome-extension = ./packages/ChromaLeon.nix;
						gnome-improved-media-controls = ./packages/gnome-improved-media-controls.nix;
						mosaic-wm-gnome-extension = ./packages/mosaic-wm.nix;
						fish-hashmap = ./packages/fish-hashmap.nix;
						anilist-gtk = ./packages/anilist-gtk;
						ami = ./packages/ami;
						nvidia-470-driver = ./packages/nvidia-470-driver.nix;
					})
					# external
					// {
						inherit (inputs'.fish-awabbre.packages) fish-awabbre;
						inherit (inputs'.fish-nixenv.packages) fish-nixenv;
						inherit (inputs'.fish-helpText.packages) fish-helpText;
						inherit (inputs'.fish-format.packages) fish-format;
						inherit (inputs'.fish-lock-buffer.packages) fish-lock-buffer;

						nightcap-android = inputs'.nightcap-android.packages.default;
						nightcap-mac = inputs'.nightcap-mac.packages.default;

						inherit (inputs'.gotohp.packages) gotohp;
						inherit (inputs'.gotohp.packages) gotohp-cli;

						paperwm = inputs'.paperwm.packages.default; # follow develop for release is incompatible
						inherit (inputs'.serein.packages) serein;
					};
			};
			flake.nixConfig = {
				extra-experimental-features = ["pipe-operators"];
				extra-substituters = ["https://drazape.github.io/nix-dryBoil?priority=90"];
				extra-trusted-public-keys = ["Drazape-nix-dryBoil-cache-1:ME8V1Dx4XGUOAYIpix2zRYt4w1aqts6/RCCSIBPo268="];
			};
		};
}
