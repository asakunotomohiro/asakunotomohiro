{
	programs.zsh = {
		enable = true;
		shellAliases = {
			#ll = "ls -Flt";
			gs = "git status";
			rebuild = "sudo darwin-rebuild switch --flake ~/.config/nix#asakunotomohiro";
		};
	};

	#programs.zsh.shellAliases = {
	#	ll = "ls -Flt";
	#	gs = "git status";
	#};
}
