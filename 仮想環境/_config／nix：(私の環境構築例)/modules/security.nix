{
	# mac端末でパスワード要求時に、指紋認証で返答する2026/06/26
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-security.pam.services.sudo_local.touchIdAuth
	security.pam.services.sudo_local.touchIdAuth = true;
}
