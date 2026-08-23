{
	# ここは、個人ユーザ限定のファイル。
	#	全ユーザ共通は、system.nixファイルに記載済み。

	programs.zsh = {
#		enable = true;	←☆system.nixで有効化済み。
#err		enable = true;

#		initExtra = ''
#			export PATH="/run/current-system/sw/bin:$PATH"
#		'';
		shellAliases = {
			#ll = "ls -Flt";
#			gs = "git status";
#			rebuild = "sudo darwin-rebuild switch --flake ~/.config/nix#asakunotomohiro";
#			tor-toggle = "/run/current-system/sw/bin/tor-toggle";
#			tor-toggle = /run/current-system/sw/bin/tor-toggle;
#			alias tor-toggle=/run/current-system/sw/bin/tor-toggle
		};
	};

}
