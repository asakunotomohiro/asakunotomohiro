{
	# mac端末でパスワード要求時に、指紋認証で返答する2026/06/26
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-security.pam.services.sudo_local.touchIdAuth
	security.pam.services.sudo_local.touchIdAuth = true;


	# iTunes Store、App Store、Apple Booksでの購入のTouch IDを無効化。
	system.defaults.CustomUserPreferences."com.apple.AppStore".useTouchIDForPurchases = false;

	# Apple PayのTouch IDを無効化。
	system.activationScripts.disableApplePayTouchID.text = ''
		sudo defaults write /Library/Preferences/com.apple.ApplePay TouchIDEnabledForApplePay -bool false
	'';
}
