{inputs', ...}:
inputs'.nightcap-android.packages.default.overrideAttrs
(previousAttrs: {
	pname = previousAttrs.pname + "-android";
})
