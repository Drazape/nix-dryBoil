{inputs', ...}:
inputs'.nightcap-android.packages.default.overrideAttrs
(finalAttrs: previousAttrs: {
	pname = previousAttrs.pname + "-android";
})
