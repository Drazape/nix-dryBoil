{
	inputs',
	lib,
	...
}:
inputs'.nightcap-android.packages.default.overrideAttrs
(previousAttrs: {
	pname = previousAttrs.pname + "-android";
	meta =
		lib.fixedPoints.fix (self:
				previousAttrs.meta
				// {
					longDescription = ''
            Android x86-64 Roblox compatibility runtime for Linux, tuned for desktop play.

            Nightcap is a Mocktail fork that runs Roblox's Android client on Linux using FreeBSD's Linuxulator.
          '';
					branch = "main";
					donationPage = "https://ko-fi.com/U7U01WTJF9";
					downloadPage = self.homepage + "/releases";
					changelog = self.homepage + "/releases";
					sourceProvenance = [lib.sourceTypes.fromSource];
				});
})
