{
	inputs',
	lib,
	...
}:
inputs'.nightcap-android.packages.default.overrideAttrs
(previousAttrs: {
	pname = previousAttrs.pname + "-android";
	meta =
		previousAttrs.meta
		// {
			longDescription = ''
        Android x86-64 Roblox compatibility runtime for Linux, tuned for desktop play.

        Nightcap is a Mocktail fork that runs Roblox's Android client on Linux using FreeBSD's Linuxulator.
      '';
			branch = "main";
			donationPage = "https://ko-fi.com/U7U01WTJF9";
			downloadPage = "https://github.com/CoderDayton/nightcap/releases";
			changelog = "https://github.com/CoderDayton/nightcap/releases";
			sourceProvenance = [lib.sourceTypes.fromSource];
		};
})
