{
	# ここは、個人ユーザ限定のファイル。
	#	全ユーザ共通は、system.nixファイルに記載済み。

	programs.zsh = {
#		enable = true;	←☆system.nixで有効化済み。
		shellAliases = {
			#ll = "ls -Flt";
#			gs = "git status";
#			rebuild = "sudo darwin-rebuild switch --flake ~/.config/nix#asakunotomohiro";	←☆名前設定。
		};
	};

}
