{
	programs.zsh = {
		enable = true;
		shellAliases = {
			#ll = "ls -Flt";
			gs = "git status";
#			rebuild = "sudo darwin-rebuild switch --flake ~/.config/nix#asakunotomohiro";	←☆名前設定。
		};
	};

	#programs.zsh.shellAliases = {
	#	ll = "ls -Flt";
	#	gs = "git status";
	#};
}
