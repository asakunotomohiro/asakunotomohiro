{ pkgs, ... }:

{
	home.username = "asakunotomohiro";
	home.homeDirectory = "/Users/asakunotomohiro";
	home.stateVersion = "25.11";
	imports = [
		./git.nix
		./zsh.nix
		./nvim.nix
	];

}
