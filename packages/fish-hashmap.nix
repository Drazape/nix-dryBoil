{
	pkgs,
	lib,
	inputs,
	...
}:
pkgs.stdenvNoCC.mkDerivation {
	name = "fish-hashmap";
	src = inputs.fish-hashmap;

	installPhase = ''
    for component in functions completions
    do ${lib.meta.getExe' pkgs.uutils-coreutils-noprefix "install"} -D --mode=644 -- ./$component/hmap.fish $out/share/fish/vendor_"$component".d/hmap.fish
    done
  '';

	meta =
		lib.fixedPoints.fix (self: {
				description = "Hash maps for Fish with list values, reference semantics, and scoped lifetime";
				longDescription = ''
          Hash map implementation for Fish with list-valued entries, shared mutable references, insertion ordering, and a lifetime that follows Fish scope.

          Requires Fish 4 or later.
        '';
				branch = "main";
				homepage = "https://github.com/JoelTowell/hashmap.fish";
				changelog = self.homepage + "/releases";
				license = lib.licenses.mit;
				sourceProvenance = [lib.sourceTypes.fromSource];
				platforms = lib.platforms.unix;
			});
}
