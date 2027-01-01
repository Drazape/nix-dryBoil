{
	description = "dryBoil mono-repo with practical packages and modules";

	inputs = {
		flake-parts = {
			type = "github";
			owner = "hercules-ci";
			repo = "flake-parts";
			inputs.nixpkgs-lib.follows = "nixpkgs";
		};
		treefmt-nix = {
			type = "github";
			owner = "numtide";
			repo = "treefmt-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixpkgs = {
			type = "github";
			owner = "NixOS";
			repo = "nixpkgs";
			ref = "nixos-unstable";
		};

		nvidia-470xx = {
			# Kepler (470) kernel-compatibility patches
			type = "github";
			owner = "haxllo";
			repo = "nvidia-470xx-linux-7.0";
			flake = false;
		};
		nvidia-470xx-upstream-patches = {
			type = "github";
			owner = "joanbm";
			repo = "nvidia-470xx-linux-mainline";
			flake = false;
		};

		paperwm = {
			type = "github";
			owner = "paperwm";
			repo = "PaperWM";
			ref = "develop"; # release is broken
			inputs.nixpkgs.follows = "nixpkgs";
		};

		chromaleon = {
			url = "https://github.com/Fabito02/ChromaLeon/releases/latest/download/user-accent-colors@fabito02.shell-extension.zip";
			flake = false;
		};
		chromaleon-preload = {
			type = "github";
			owner = "Fabito02";
			repo = "chromaleon-preload";
			flake = false;
		};

		gnome-bluetooth-battery-indicator = {
			type = "github";
			owner = "MichalW";
			repo = "gnome-bluetooth-battery-indicator";
			flake = false;
		};
		gnome-improved-media-controls = {
			type = "github";
			owner = "m-obeid";
			repo = "gnome-improved-media-controls";
			flake = false;
		};
		gotohp = {
			type = "github";
			owner = "xob0t";
			repo = "gotohp";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		mosaic-wm = {
			type = "github";
			owner = "CleoMenezesJr";
			repo = "MosaicWM";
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
			type = "github";
			owner = "ViceVerse-cz";
			repo = "Serein";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		zapfast = {
			type = "github";
			owner = "crmne";
			repo = "zapfast";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		hylki = {
			type = "github";
			owner = "clementpoiret";
			repo = "hylki-flake";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		fish-hashmap = {
			type = "github";
			owner = "JoelTowell";
			repo = "hashmap.fish";
			flake = false;
		};
		puffer-fish = {
			type = "github";
			owner = "nickeb96";
			repo = "puffer-fish";
			flake = false;
		};

		anilist-gtk = {
			type = "github";
			owner = "lunananananananana";
			repo = "AniList-GTK";
			flake = false;
		};
		ami = {
			type = "github";
			owner = "zigamacele";
			repo = "ami";
			flake = false;
		};
		pullyard = {
			url = "https://github.com/pullyard/pullyard/releases/latest/download/PullYard-linux-x86_64.tar.gz";
			flake = false;
		};

		fish-awabbre = {
			type = "github";
			owner = "Drazape";
			repo = "fish-awabbre";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
				treefmt-nix.follows = "treefmt-nix";
				fish-decorate.follows = "fish-decorate";
			};
		};
		fish-nixenv = {
			type = "github";
			owner = "Drazape";
			repo = "fish-nixenv";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		fish-decorate = {
			type = "github";
			owner = "Drazape";
			repo = "fish-decorate";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		fish-lock-buffer = {
			type = "github";
			owner = "Drazape";
			repo = "fish-lock-buffer";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};

		nightcap-android = {
			type = "github";
			owner = "CoderDayton";
			repo = "nightcap";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				flake-parts.follows = "flake-parts";
			};
		};
		nightcap-mac = {
			type = "github";
			owner = "CoderDayton";
			repo = "nightcap-mac";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = inputs @ {flake-parts, ...}:
		flake-parts.lib.mkFlake {inherit inputs;} {
			systems = ["x86_64-linux"];
			imports = [
				inputs.treefmt-nix.flakeModule
				flake-parts.flakeModules.easyOverlay
			];
			perSystem = {
				system,
				inputs',
				pkgs,
				lib,
				config,
				...
			}: {
				treefmt.config = {
					projectRootFile = "flake.nix";
					programs =
						lib.attrsets.genAttrs
						[
							# Nix
							"alejandra" # formatting
							"statix" # lint
							"deadnix" # deadcode
							"flake-edit" # autofollow
							# Rust
							"rustfmt"
						]
						(_formatter: {enable = true;});
				};
				_module.args.pkgs = import inputs.nixpkgs {
					inherit system;
					config = {
						allowUnfree = true;
						nvidia.acceptLicense = true;
					};
				};

				packages = builtins.import ./packages {inherit pkgs lib inputs inputs';};
				overlayAttrs.dryboil = config.packages;
			};
			flake.nixConfig = {
				extra-experimental-features = ["pipe-operators"];
				extra-substituters = ["https://drazape.github.io/nix-dryBoil?priority=90"];
				extra-trusted-public-keys = ["Drazape-nix-dryBoil-cache-1:ME8V1Dx4XGUOAYIpix2zRYt4w1aqts6/RCCSIBPo268="];
			};
		};
}
