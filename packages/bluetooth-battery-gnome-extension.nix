{
	pkgs,
	inputs,
}:
pkgs.gnomeExtensions.bluetooth-battery.overrideAttrs {src = inputs.gnome-bluetooth-battery-indicator;}
