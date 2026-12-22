dryBoil mono-repo with practical packages and modules

> [!NOTE]
> The repository is currently in alpha

# Installation Instructions
## 1. Add input
Add `dryboil` as an input to your `flake.nix`
```nix
inputs = {
	…
	dryboil = {
		type="github"; owner="drazape"; repo="dryBoil";
		ref = "alpha"; # most up-to-date packages
		inputs.nixpkgs.follows = "nixpkgs"; # optional
	};
	…
};
…
```

## 2. Add the Overlay
Add the dryBoil overlay to access package attributes from `pkgs.dryboil`

Put the following in a NixOS module where you can access `inputs`:
```nix
nixpkgs.overlays = [inputs.dryboil.overlays.default]
```

## 3. Install package
Simply install the desired package in your system environment using the overlay:
```nix
{pkgs, ...}: {
	environment.systemPackages = [
		…
		pkgs.dryboil.<packageName>
		…
	];
}
```

> [!TIP]
> See a package's Readme for special instructions, and refer [package names from the flake](./flake.nix#L99)
