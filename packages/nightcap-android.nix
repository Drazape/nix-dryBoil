{inputs', ...}:
inputs'.nightcap-android.packages.default.overrideAttrs
(_finalAttrs: previousAttrs: {
	pname = previousAttrs.pname + "-android";
})
